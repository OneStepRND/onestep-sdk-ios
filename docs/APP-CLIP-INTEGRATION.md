# Recording in an App Clip

This guide covers an App Clip that uses `OneStepSDK` directly, without OneStep UIKit, to record a timed walk and analyze it.

A working sample that builds in CI is in the samples repository: [AppClipSample](https://github.com/OneStepRND/onestep-sdk-ios-samples/tree/main/AppClipSample).

Version numbers below are the first SDK release with the behavior described. Use 2.4.5 or later.

## Setup

1. **Add the `-core` package.** Depend on `https://github.com/OneStepRND/onestep-sdk-ios` at an `X.Y.Z-core` version, for example `2.4.16-core`. The `-core` build has no HealthKit references, and App Clips can't use HealthKit.
2. **Info.plist.** Add `NSMotionUsageDescription`, because the recorder reads the pedometer and motion activity. Don't add `UIBackgroundModes`: App Clips may not declare any.
3. **Initialize without location.**

   ```swift
   OneStep.initialize(
       onAuthLost: { error in /* re-identify, or end the experience */ },
       configuration: OSTConfiguration(additionalConfigurations: [
           "avoidEnablingLocationServices": .bool(true),
       ])
   )
   ```

   Don't call `OneStep.registerBGTasks()`, because App Clips can't use `BGTaskScheduler`. The SDK detects an App Clip and never arms background collection there.
4. **Identify the patient** with `setPatient(apiKey:customerPatientId:identityVerification:)` before you get the recorder. `motionLab()` fails with `.notIdentified` until then. The `customerPatientId` must be an opaque id with no names, emails or record numbers in it. Keep patient identity out of the invocation URL as well, because anyone who scans the App Clip Code can read it.

## Recording a timed walk

```swift
let recorder = try OneStep.shared().flatMap { $0.motionLab() }.get().recorder

// 1. When the get-ready screen appears:
recorder.prepareForRecording(for: .walk)

// 2. At "Go":
recorder.start(activityType: .walk, duration: 20, userInputMetadata: nil, customMetadata: nil)

// 3. At the deadline: nothing. The SDK stops the recording.

// 4. When recorderState publishes .finishedRecording (not on .error):
let measurement = await recorder.analyze()   // progress and result on analyzerState

// 5. When the flow ends, whether it finished, failed or was cancelled:
recorder.reset()
```

Both `recorderState` and `analyzerState` replay their current value when you subscribe. Drop that first value with `dropFirst()`, so a previous recording's `.finishedRecording` doesn't start a new analysis.

## Questions integrators ask

### Who calls `stop()` when the duration is up?

The SDK does. `start(activityType:duration:…)` arms an auto-stop that checks the recording window every quarter second and stops the recording when the deadline passes. It runs the same check when the app becomes active again.

Call `stop()` yourself only when the user ends the walk early. Don't run a host timer that also calls `stop()` at the deadline. Before 2.4.5, that second call raced the auto-stop and could end in `.recorderNotCapturing`, or in a `generalError` from `analyze()`. From 2.4.5 on, the repeated `stop()` is ignored, but it is still unnecessary.

To show a countdown, read `recordingWindow`: `window.remaining()` follows the same deadline the auto-stop uses.

### Is `analyze()` automatic?

No. When `recorderState` reaches `.finishedRecording`, call `await recorder.analyze()`. It uploads the recording and waits for the analysis. Follow progress and the result on `analyzerState`:

| `analyzerState` | Meaning |
|---|---|
| `.analyzing(...)` | Upload or analysis in progress |
| `.analyzedAndSavedSuccessfully(measurement)` | Analysis finished. `measurement.summary_url` links to the web summary when there is one. An empty analysis (`result_state` 0) also arrives here, with the reason in `measurement.error?.code` |
| `.uploadedWithoutAnalysis(measurement)` | Uploaded, for a recording type the server doesn't analyze |
| `.savedPendingSync(measurement)` | No connection. The recording is stored on the device and uploaded on a later sync |
| `.error(...)` | `analysisTakingTime`, `noInternetConnection`, `notAuthenticated` or `generalError` |

From 2.4.8, `recordingEvents` also publishes each moment of a recording (`started`, `stopped`, `saved`, `error` and others). Don't call `analyze()` on `stopped` alone: an interrupted recording also sends `stopped`, followed by `error`, and is never stored. `.finishedRecording` is sent only for a recording that will be stored.

A recording saved while offline uploads when the connection returns while the App Clip is open (2.4.8+), or the next time it runs online. iOS can remove an App Clip that hasn't been used for a while, with its data, so a recording that never got a connection can be lost.

### Why does the interruption error appear late?

The auto-stop runs on the main run loop, and the run loop doesn't run while iOS has suspended the app. If the App Clip is suspended during the walk, for example because the phone was locked or the user switched apps, nothing happens at the deadline. When the user returns to the App Clip, the auto-stop runs, finds that the deadline has passed and stops the recording. If the suspension cost more than 10 seconds of signal, the recording is discarded and the recorder reports `.error(type: .recordingInterrupted)`. See [When is a recording discarded?](#when-is-a-recording-discarded)

So the error appears when the user comes back to the phone, not at the moment the walk should have ended.

### What keeps the recording running in an App Clip?

Much less than in a full app:

- **No location keep-alive.** A full app can keep a location session running in the background during a recording. With `avoidEnablingLocationServices`, which an App Clip needs, there is none.
- **No background modes.** App Clips can't declare `UIBackgroundModes`.
- **Little or no background time.** The SDK asks iOS for background time with `beginBackgroundTask`. A full app usually gets about 30 seconds after it leaves the screen. Apple doesn't say how much an App Clip gets, so plan for none: a lock or an app switch can suspend the App Clip at once.
- **The display stays awake.** From 2.2.0, the SDK holds the idle timer during a measurement, so the phone doesn't auto-lock.

Call `prepareForRecording(for:)` when the get-ready screen appears (2.3.1+; 2.1.3+ as `prepareForRecording()`). It requests the background time and the display hold while the app is certainly on screen. It is safe to call more than once. `reset()` releases both if the user leaves without recording.

In practice, keep the App Clip on screen for the whole walk. Tell the user to put the phone in a pocket without pressing the side button, and not to switch apps until the walk ends.

### Who owns the idle timer?

The SDK, from 2.2.0. Don't set `UIApplication.shared.isIdleTimerDisabled` around a recording. The SDK turns it on at `prepareForRecording(for:)`, or at `start()` if you don't call that. It turns it off once the recording has been stored, or at `reset()`. It sets it to `false` rather than restoring an earlier value, so if your App Clip needs the screen awake for another reason, set it again after the recording.

On 2.2.0 only, an App Clip could be left with the idle timer off until the process ended. 2.2.1 fixed this.

### When is a recording discarded?

A recording is discarded when its signal is measurably truncated, not just because the app went to the background. Either of these applies:

- the time that passed exceeds the length of sensor data captured by more than 10 seconds, or
- there is a gap of more than 10 seconds between two consecutive sensor samples.

Going to the background alone doesn't discard a recording. A gap of up to 10 seconds is kept, with that stretch missing from the signal. A discarded recording is neither stored nor uploaded, so a badly truncated measurement never reaches a clinician. The recorder reports `.error(type: .recordingInterrupted)`, and the user records again.
