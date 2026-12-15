## OneStep iOS SDK 2.4.22
###### Release Date: 2026-12-15

### ⚠️ Breaking Changes
* **Private data transfer is now OneStep VPN**: the `OneStepPrivateDataTransfer` product and module are now `OneStepVPN`. `OSTPrivateDataTransfer`, `OSTPrivateDataTransferControlling` and `OSTPrivateDataTransferProvider` are now `OSTVPN`, `OSTVPNControlling` and `OSTVPNProvider`. Rename the Info.plist key `OneStepPrivateDataTransferAppGroup` to `OneStepVPNAppGroup` in both the app and the packet-tunnel extension; without it, the VPN tier stays off. The VPN profile appears as "OneStep VPN" in Settings. Patients turn the VPN on again once.

### 🐛 Bug Fixes & Reliability
* **Background walks are recorded while the phone is locked, even in apps that protect their files**: when an app sets `NSFileProtectionComplete` as its default, the SDK's database, log outbox and VPN-extension files are still readable while the phone is locked. Background walks are recorded and uploaded without waiting for an unlock.
* Also published as `2.4.22-core`, the HealthKit-free build. The `-core` package does not include the `OneStepVPN` product.

---

## OneStep iOS SDK 2.4.21
###### Release Date: 2026-12-14

### ✨ Features
* **Private data transfer pauses and resumes with the server setting**: when the server turns the private data transfer tier off, the SDK stops the VPN tunnel, and when the server turns it back on, the SDK starts it again without the patient opening the app. Read `OSTPrivateDataTransfer.isPausedBySDK` to tell an SDK pause from a patient who switched the VPN off, and keep the patient's opt-in during a pause. If the tunnel can't be resumed without the patient (for example, another VPN app holds the slot), call `OSTPrivateDataTransfer.resumeDeclined()` so your UI can ask them. `OSTPrivateDataTransferControlling` gains `resumeAfterSDKPause()`, which calls `activate()` by default, so existing hosts need no change.

### 🐛 Bug Fixes & Reliability
* **No background work in hosts that don't monitor**: an App Clip, an app extension, or a host that sets `avoidBackgroundMonitoring` in `additionalConfigurations` no longer starts background location, background sync or background reporting, and its heartbeat reports background collection as off. Background sync is also no longer requested by a host that never registered its background task handler. Hosts that monitor in the background are unchanged.
* **Location stops when monitoring is opted out**: the SDK's ambient location session now stops when the patient opts out of background monitoring.
* **A silent push can repair a device**: a silent push now always refreshes the account's settings, including right after a sync, so a device that missed a setting change is put right without the app being opened.
* **Background tasks end cleanly**: the background task and the HealthKit wake wait for a walk in progress before they complete, and a background task that runs out of time ends instead of starting again.
* **Private data transfer keeps walks with the right patient**: walks recorded before a logout or a patient change are never attached to the next patient, and logout removes the VPN extension's stored walks even if this app session never turned the tier on.
* **Private data transfer is more robust**: the VPN extension keeps collecting through network outages, another VPN taking over, and device clock changes; it waits for the first unlock after a restart before writing; and the SDK asks iOS before treating a quiet extension as stopped.
* **Clearer upload failures**: a failed upload now reports its real reason (network, server error, rejected request). When the server keeps refusing an account (for example, a deactivated organization), the SDK retries once a day instead of on every pass, and keeps the data so it uploads if the account is restored.
* Also published as `2.4.21-core`, the HealthKit-free build (zero HealthKit API references, for hosts with no HealthKit feature — App Review guideline 2.5.1). The `-core` package does not include the `OneStepPrivateDataTransfer` product.

---

## OneStep iOS SDK 2.4.17
###### Release Date: 2026-12-07

### 🐛 Bug Fixes & Reliability
* **Location permission changes reach the server right away**: when the patient changes the app's location permission (for example, turns on "Always"), the SDK now reports the new permission state immediately instead of at the next app open.

---

## OneStep iOS SDK 2.4.16
###### Release Date: 2026-12-06

### ⚠️ Breaking Changes
* **`uploadPendingUploads()` uploads only the signed-in clinician's recordings**: it no longer uploads recordings another clinician kept with `logout(pendingUploads: .keep)`. Those recordings stay on the device, are not counted, and upload when the clinician who recorded them signs in again. Recordings with no owner upload as before. This replaces the 2.4.14 behavior, where the call took over every waiting recording: a host that relied on it to send a previous clinician's recordings now leaves them waiting.

### 🐛 Bug Fixes & Reliability
* **Crash during background walk capture**: a short background capture that ended while a motion sample was still being written could crash the app. The capture now finishes writing the sample first.
* Also published as `2.4.16-core`, the HealthKit-free build.

---

## OneStep iOS SDK 2.4.15
###### Release Date: 2026-12-03

### 🐛 Bug Fixes & Reliability
* **An in-app recording uploads once**: when several uploads ran at the same time (a sync, a retry, returning to the foreground, `analyze()`), one recording could be sent more than once. A recording is now sent by one upload at a time; if that upload fails, the next one retries it.
* Also published as `2.4.15-core`, the HealthKit-free build.

---

## OneStep iOS SDK 2.4.14
###### Release Date: 2026-12-02

### ✨ Features
* **Upload recordings another clinician kept**: `OneStep.uploadPendingUploads()` uploads now the in-app recordings waiting to upload, including those a previous clinician kept with `logout(pendingUploads: .keep)`, each for the patient it was recorded for, and returns how many still wait. It is the alternative to `deletePendingUploads()` when the signed-in clinician may send what was kept (for example, a clinician of the same organization). The recordings become the signed-in clinician's first, so one that fails to upload retries at their next sync.

### 🐛 Bug Fixes & Reliability
* **A walk still recording during `logout(pendingUploads: .keep)` stays with its clinician**: it was saved with no owner and could upload under the next clinician who signed in. It now belongs to the clinician signed in when the recording started.
* Also published as `2.4.14-core`, the HealthKit-free build.

---

## OneStep iOS SDK 2.4.13
###### Release Date: 2026-11-30

### ⚠️ Breaking Changes
* **`logout` takes a choice for recordings not yet uploaded**: `logout(uploadPending: Bool)` is replaced by `logout(pendingUploads: OSTPendingUploads = .upload)`. `.upload` uploads them first (the default, as before), `.discard` deletes them without uploading ("log out anyway"), and `.keep` keeps them for the next sign-in. Migration: `logout(uploadPending: false)` → `logout(pendingUploads: .discard)`. `logout()` with no argument is unchanged.

### ✨ Features
* **Keep recordings that have not uploaded when the session ends**: `logout(pendingUploads: .keep)` signs out as usual but keeps every in-app recording still waiting to upload, so a clinician logged out by an expired session does not lose a walk. Only recordings that already uploaded are deleted. Nothing uploads until the host identifies a user again. Kept recordings belong to the clinician who saved them (`setIdentity(.clinician(id:))`): they upload when that clinician signs in again, and another clinician's session neither uploads nor counts them.
* **Delete recordings that have not uploaded**: `OneStep.deletePendingUploads()` deletes every in-app recording still waiting to upload, with no network call, and returns how many it deleted. Call it before a different user signs in when kept recordings must not upload under that user.
* **`pendingUploadCount()` counts only the signed-in clinician's recordings** (and recordings with no owner).
* **Record before the session exists**: `setPatient(authPatientUuid:sessionPending:userAttributes:)` with `sessionPending: true` lets a host bind a patient and record before sign-in. The SDK sends no request until the host calls `sessionIsPresent()`, then uploads the saved recording as usual. Without the new option nothing changes.
* Also published as `2.4.13-core`, the HealthKit-free build (zero HealthKit API references, for hosts with no HealthKit feature — App Review guideline 2.5.1). The `-core` package does not include the `OneStepPrivateDataTransfer` product.

---

## OneStep iOS SDK 2.4.12
###### Release Date: 2026-11-25

### ✨ Features
* **Optional notification for each background walk upload**: set `OSTPrivateDataTransfer.notifiesOnBackgroundWalkUpload = true` (off by default; meant for a host's developer or QA settings) and the VPN extension posts a local notification each time a background walk upload is confirmed: "Walk uploaded", with the walk's start time, steps and duration in seconds. All of these notifications group together. It needs the host's notification permission, which the SDK never requests. Nothing about the walk is logged.
* **Report the host app's installation id**: pass `OSTConfiguration(installationId:)` to `initialize` so the SDK reports the same installation id as your app's own analytics (on connect, on the heartbeat and in `OSTTelemetryEvent.installationId`). The SDK keeps the id across launches until a different one is given; `nil` (the default) keeps the SDK's own id. It never changes the device id the SDK connects with. Use an opaque random id, such as a UUID.

### 🐛 Bug Fixes & Reliability
* **Early-morning walks are collected**: when the server sends no quiet hours, background capture now pauses only from 00:00 to 05:00 (was 23:00–07:00), and a walk already in progress is recorded even inside that window. Server-provided quiet hours still take precedence.
* **Upload errors reported accurately**: a connection that times out, is refused or drops during an upload, while the device is online, is now reported as a network error (`noInternetConnection`) instead of a server error, matching the Android SDK.
* **Private data transfer keeps collecting walks when things go wrong**: the VPN extension now recovers by itself when the motion stream or step counter stops answering, and when a storage file is damaged or missing. Being offline or signed out no longer uses up upload retries, a full disk pauses uploads for 15 minutes instead of failing them, and a walk waiting to upload is kept for 7 days (was 48 hours). Walks recorded after the device clock is set back are found again.
* **Correct walks when the device sleeps**: samples keep their real time when the device sleeps during a walk. Separate parts of a walk are no longer joined into one recording, and a part with too little data is not uploaded.
* **The host app is never put at risk**: `requestPermission` answers exactly once, on the main thread, from any calling thread. The host's tunnel controller is always called on the main thread, in the order the requests were made. The app no longer holds a file lock in the shared App Group container while it could be suspended.
* **Lower battery and memory use**: the VPN extension does not sample motion while Motion & Fitness access is denied, stops sampling after 10 minutes with no step data, writes shared state at most once a minute, and keeps a hard cap on samples held in memory.
* **Upload reporting**: every walk uploaded in the background is reported, including the time from the end of the walk to the confirmed upload, and each way a walk can be lost is counted in the daily status. Extension analytics honour the host's analytics opt-out (`ingestLoggingEnabled = false`), and they keep reaching OneStep when the host app routes its own SDK telemetry through `OneStep.setTelemetrySink`, which covers the app's process only.
* 2.4.11 was published only as `2.4.11-core`; the full SDK gets its Private data transfer fixes (the last five above) with this release.
* Also published as `2.4.12-core`, the HealthKit-free build (zero HealthKit API references, for hosts with no HealthKit feature — App Review guideline 2.5.1). The `-core` package does not include the `OneStepPrivateDataTransfer` product.

---

## OneStep iOS SDK 2.4.10
###### Release Date: 2026-11-22

### 🐛 Bug Fixes & Reliability
* **Private data transfer resource metrics arrive daily**: the VPN extension's CPU and network figures are now reported with the app's daily battery metrics, even when the host app stays suspended for days. Previously they waited for the app's next cold launch.
* Also published as `2.4.10-core`, the HealthKit-free build (zero HealthKit API references, for hosts with no HealthKit feature — App Review guideline 2.5.1). The `-core` package does not include the `OneStepPrivateDataTransfer` product.

---

## OneStep iOS SDK 2.4.9
###### Release Date: 2026-11-19

### 🐛 Bug Fixes & Reliability
* **`reset()` right after `stop()` keeps the recording**: the recording is now saved instead of discarded. Events arrive as `stopped`, `reset`, then `saved` or `error`, and `saved` may arrive after `analyzerState(.analyzing)`.
* **Back-to-back recordings stay separate**: stopping a recording and starting the next one straight away no longer mixes them up. Each recording keeps its own metadata, background time and keep-awake hold, and `analyze()` always analyzes the recording that was stopped. After a cancelling stop, the next `start()` waits until the earlier recording is saved.
* **A failed stop releases what it held**: the background task and keep-awake hold are released when a stop fails.
* **Private data transfer follows the server setting**: when the server turns the private data transfer tier off, a VPN tunnel still running — left by an earlier app session, or switched on again in iOS Settings — is now stopped. The VPN profile stays installed, so turning the tier back on shows no new system prompt.

---

## OneStep iOS SDK 2.4.8
###### Release Date: 2026-11-18

### ✨ Features
* **Recording events**: the recorder's new `recordingEvents` publisher emits each moment of an in-app recording, once each and in order: `started`, `stopped` (with the reason: user, timeout or deadline), `readyForAnalysis`, `saved`, `reset` and `error`. Every event carries the recording's `sessionId`. Event names and payloads match the Android SDK. The SDK itself gives no feedback on these events; hosts decide what to do.
* **Know when a saved recording reaches the server**: the new `OneStep.measurementUploads` publisher emits once for each recording that was saved on the device and uploaded later, for example after it was recorded offline. Use it to refresh any screen that shows data from the server.

### 🐛 Bug Fixes & Reliability
* **No false "You're offline"**: a recording is always uploaded when the device has a connection. A stale offline signal no longer keeps it on the device.
* **Offline recordings upload on their own**: recordings saved while offline now upload as soon as the connection returns or the app comes back to the foreground. They no longer wait for the next sync or a logout.
* **Accurate upload errors**: a server error during upload is now reported as an error, not as "You're offline". A recording made with no connection is still saved and uploaded later.
* **Results for recordings uploaded later**: the analysis of a recording that uploaded after the fact is now fetched onto the device.

---

## OneStep iOS SDK 2.4.6
###### Release Date: 2026-11-12

### ✨ Features
* **Logout without uploading pending recordings**: `OneStep.logout(uploadPending:)` takes an optional `uploadPending` flag. The default, `true`, behaves exactly as before. With `false`, logout skips uploading recordings that are still pending and deletes them with the rest of the local data, so a "Log out anyway" action no longer waits up to 10 seconds for uploads. The server disconnect and session-cookie clear still run. Existing `logout()` calls are unchanged.

### 🐛 Bug Fixes & Reliability
* **Short sit-to-stand recordings are kept**: sit-to-stand recordings of 3 seconds or more are now kept and uploaded, matching the Android SDK. Previously a sit-to-stand recording under 10 seconds was discarded without upload, so a recording stopped early could not be saved. Walks and all other activities still need 10 seconds.
* **Background upload reliability**: after background uploads were stopped, a late system callback could start upload work on a background session that was no longer valid. Those callbacks are now ignored, while a relaunch delivered by the system still finishes its pending events.
* Also published as `2.4.6-core`, the HealthKit-free build (zero HealthKit API references, for hosts with no HealthKit feature — App Review guideline 2.5.1). The `-core` package does not include the `OneStepPrivateDataTransfer` product.

---

## OneStep iOS SDK 2.4.5
###### Release Date: 2026-11-10

### 🐛 Bug Fixes & Reliability
* **Timed recordings no longer fail when stopped at the deadline**: when your app called `stop()` at the same moment the recorder reached its own deadline, the second call could make `analyze()` read the recording before it was saved and report `generalError`. A repeated `stop()` for a recording that is already stopping is now ignored.
* **Reported duration matches the length you set**: a timed recording that runs to its deadline reports its configured length in `metadata.seconds` (for example 10 rather than 9) even when your app's own timer calls `stop()` a few milliseconds early. A recording stopped early still reports the time actually recorded.
* Also published as `2.4.5-core`, the HealthKit-free build (zero HealthKit API references, for hosts with no HealthKit feature — App Review guideline 2.5.1). The `-core` package does not include the `OneStepPrivateDataTransfer` product.

---

## OneStep iOS SDK 2.4.4
###### Release Date: 2026-11-09

> **Use 2.4.4 instead of 2.4.3.** The `2.4.3` tag of this package points at the 2.4.2 binary, so apps that resolved 2.4.3 through Swift Package Manager are running 2.4.2. 2.4.4 contains everything that was meant to ship in 2.4.3, plus the changes below. (`2.4.3-core` was not affected.)

### ✨ Features
* **Pending upload count**: `OneStep.pendingUploadCount()` returns how many in-app recordings are still waiting to upload. It reads the local store only (no network, no sync) and counts what a sync from the current session would upload: a patient session counts that patient's recordings, a clinician session counts every un-uploaded recording, and with nobody signed in the count is 0. Background samples are not included. Returns `.notInitialized` before `initialize`.
* **Cancellable logout**: cancelling the task that awaits `OneStep.logout()` stops the logout's uploads at once. Local data is still wiped, but the server disconnect and session-cookie clear are skipped, so a "Log out now" button can't end the next user's session. The `logout()` signature is unchanged.
* **Host session id** (from 2.4.3): `OSTConfiguration` has an optional `sessionId`. When set, the SDK's telemetry carries your app's session id, so one run can be traced across your analytics and the SDK's. It is read once at `initialize`; `updateConfiguration` does not change it.

### 🐛 Bug Fixes & Reliability
* **No crash without the Location background mode**: an app without `location` in `UIBackgroundModes` no longer crashes when the SDK enables background location (after `setPatient`, on silent restore, or during an in-app recording). The SDK skips background location instead and logs it once per launch.
* **Upload diagnostics**: background upload events report the real signed-URL status, one event per batch, and the VPN extension's daily CPU measurement stays in one window across suspensions.
* **Logging**: more accurate location-session logs, and event timestamps are formatted with less overhead.
* Also published as `2.4.4-core`, the HealthKit-free build (zero HealthKit API references, for hosts with no HealthKit feature — App Review guideline 2.5.1). The `-core` package does not include the `OneStepPrivateDataTransfer` product.

---

## OneStep iOS SDK 2.4.2
###### Release Date: 2026-11-02

### ✨ Features
* **Privacy manifest**: the `OneStepSDK` and `OneStepPrivateDataTransfer` frameworks now ship a `PrivacyInfo.xcprivacy`. It declares the required-reason APIs the SDK uses and the data it collects (health and fitness, audio for Dual Task walks, patient profile fields set through `updateUserAttributes`, user and device identifiers, and crash and performance diagnostics), all for app functionality and none for tracking. Xcode includes it in your app's privacy report automatically.

### 🐛 Bug Fixes & Reliability
* **Background diagnostics**: the SDK reports more detail about background collection (which collection method was active, wake-ups, upload attempts, and battery and screen-time context) so background gaps can be investigated without extra setup in the host app.
* Also published as `2.4.2-core`, the HealthKit-free build (zero HealthKit API references, for hosts with no HealthKit feature — App Review guideline 2.5.1). The `-core` package does not include the `OneStepPrivateDataTransfer` product.

---

## OneStep iOS SDK 2.4.1
###### Release Date: 2026-11-02

### 🐛 Bug Fixes & Reliability
* **Patient switch keeps unsynced walks**: switching to a different patient no longer deletes the previous patient's recordings that haven't uploaded yet. They stay on the device, tagged with their patient, and upload on a later sync that may act for that patient. The switch no longer waits on the network.
* **Recordings on an expired session**: when the session has expired, `start()` checks with the server before recording. If the server confirms the session is expired, the recording is refused with `.notAuthenticated` ("sessionExpired") instead of being lost after the walk. Uploads rejected with 401 are reported as session expired, and pending recordings upload once the session is valid again.
* **Missing Info.plist keys no longer crash the host**: if `NSMotionUsageDescription` is missing, or `NSMicrophoneUsageDescription` is missing for a Dual Task walk, the recording is refused with an error that names the missing key, instead of iOS terminating the app.
* **Crash hardening**: removed several places where the SDK could crash the host app (thread-safety of module accessors, background-task registration called more than once, defensive handling of invalid values).
* **Crash visibility**: the SDK reports crash and hang diagnostics from MetricKit when its own code is in the call stack, so SDK-related crashes can be investigated without any extra setup in the host app.
* **Privacy**: the SDK no longer writes patient details, request or response bodies, or credentials to its logs, and new installs send a hashed device identifier instead of the raw vendor ID.
* **Less log noise**: routine messages moved to debug level and permission events are reported only when the permission actually changes.
* Also published as `2.4.1-core`, the HealthKit-free build (zero HealthKit API references, for hosts with no HealthKit feature — App Review guideline 2.5.1). The `-core` package does not include the `OneStepPrivateDataTransfer` product.

---

## OneStep iOS SDK 2.3.21
###### Release Date: 2026-10-28

### ✨ Features
* **`OSTError.isRetryable`**: new property that reports whether a failed call is worth retrying. It is `true` for `.noConnection`, `.networkError`, `.timeout`, and `.serverError` with status 408, 429 or 5xx. Check it instead of matching individual error cases.
* **`MockMotionLab.updateMeasurementError`**: lets hosts test how they handle a failed measurement update.

### 🐛 Bug Fixes & Reliability
* **Typed errors from measurement updates**: `updateMeasurement` now throws only `OSTError`, so a host can tell a network failure (`.noConnection`, `.timeout`, `.networkError`) from a server rejection (`.serverError`) or an expired session (`.sessionExpired`). It used to report every failure as the same generic error. `updateBalanceResult` uses the same mapping and no longer reports every transport failure as `.noConnection`.
* **Background collection with the VPN grant**: when the Private Data Transfer (VPN) tier is active and its tunnel is running, it now handles background walk collection on its own, and Location Always and URL wake-ups stand down. If the tunnel fails to start or stops, Location Always and URL wake-ups take over again automatically. Without the VPN grant, URL wake-ups can now run alongside Location Always.
* Also published as `2.3.21-core`, the HealthKit-free build (zero HealthKit API references, for hosts with no HealthKit feature — App Review guideline 2.5.1).

---

## OneStep iOS SDK 2.3.19
###### Release Date: 2026-10-28

### 🐛 Bug Fixes & Reliability
* **Background diagnostics**: each background walk sample now reports what woke the app to collect it, and the background heartbeat and daily battery diagnostics now report their fields correctly. No API changes.

---

## OneStep iOS SDK 2.3.15
###### Release Date: 2026-10-23

### ✨ Features
* **VPN permission request**: hosts that use the Private Data Transfer (VPN) tier can now let the SDK's permission flow ask for the VPN grant. Implement the new `OSTPrivateDataTransferControlling.requestPermission(completion:)` on your tunnel controller. It has a default implementation that answers `false`, so existing hosts still compile. The SDK calls it through `OSTPrivateDataTransfer.requestPermission(completion:)`.
* **New `OSTPrivateDataTransfer` properties**: `replacesLocationAlways` reports whether background walk analysis uses the VPN grant instead of Location Always for the current account. `grantsBackgroundMonitoring` reports whether the VPN grant is approved and switched on, so a VPN turned off in iOS Settings no longer counts as granted.

### 🐛 Bug Fixes & Reliability
* **URL wake-ups only when no background permission is granted**: with the VPN grant active or Location Always granted, the SDK no longer schedules URL wake-ups, saving battery. They still run as the fallback for patients with neither.

---

## OneStep iOS SDK 2.3.14
###### Release Date: 2026-10-20

### ⚠️ Breaking Changes
* **Measurement location coordinates removed**: `OSTMeasurementMetadata.geoLat` and `geoLng`, and the matching initializer parameters, are removed. The SDK no longer stores or uploads location coordinates with measurements. Remove these arguments from any `OSTMeasurementMetadata(...)` call.

### 🐛 Bug Fixes & Reliability
* **Background crash fix**: fixed a crash that could occur when background data collection scheduled work on a background session that had already been shut down.
* Also published as `2.3.14-core`, the HealthKit-free build (zero HealthKit API references, for hosts with no HealthKit feature — App Review guideline 2.5.1).

---

## OneStep iOS SDK 2.3.13
###### Release Date: 2026-10-18

### 🐛 Bug Fixes & Reliability
* **Logout data safety**: logging out now uploads pending recordings first, and local recording data is always deleted at logout — even when the network or server is unavailable. Nothing is ever uploaded after logout.
* **Diagnostics reliability**: SDK diagnostic events now carry descriptive event names, and transient network or server errors no longer discard queued diagnostics.

---

## OneStep iOS SDK 2.3.12
###### Release Date: 2026-10-14

### 🐛 Bug Fixes & Reliability

* **Push tokens register reliably**: a push token supplied via `updatePushToken` before sign-in is no longer dropped — it is stored and registered automatically the moment the session is identified, and re-registered when the active patient changes. The method now returns what it did (`accepted` / `queued` / `unchanged`; `@discardableResult`, existing call sites unaffected), and a new `force:` parameter re-sends a token the SDK already holds.
* **An expired session is reported as `notAuthenticated`**: when a measurement upload fails because the session expired, the SDK surfaces `notAuthenticated` instead of a generic server/connectivity error, so host apps can route users to re-authentication instead of showing an "offline" message. The OneStepUIKit 2.3.12 recording flow shows a dedicated "Session Expired" screen for it.
* **Background collection restored to full cadence on devices with Location Always**: on cohorts with the URL-wake data-collection strategy enabled, devices that also had Location "Always" granted were unintentionally throttled to one background recording per 3 minutes during walks. They now record at the normal ~35-second cadence again; the throttle applies only to devices that rely solely on the URL-wake mechanism.
* **Background keep-alive requests back off on server errors**: a keep-alive request answered with an HTTP error used to retry immediately, which could produce a burst of requests during a server-side outage; such responses now count toward the same backoff as connection failures.

---

## OneStep iOS SDK 2.4.0
###### Release Date: 2026-10-14

### 🐛 Bug Fixes & Reliability

* **Background collection restored to full cadence on devices with Location Always**: on cohorts with the URL-wake data-collection strategy enabled, devices that also had Location "Always" granted were unintentionally throttled to one background recording per 3 minutes during walks. They now record at the normal ~35-second cadence again; the throttle applies only to devices that rely solely on the URL-wake mechanism.
* Also published as `2.4.0-core`, the HealthKit-free build (zero HealthKit API references, for hosts with no HealthKit feature — App Review guideline 2.5.1).

---

## OneStep iOS SDK 2.3.11
###### Release Date: 2026-10-13

### ✨ Features

* **Static Balance duration selection**: Static Balance supports per-condition recording lengths (10/20/30 seconds). The minimum accepted Static Balance recording is now 3 seconds, so a trial the clinician ends early is saved with its real elapsed time instead of being rejected as too short.

### 🐛 Bug Fixes & Reliability

* **Background recordings shorter than 10 seconds are no longer uploaded**: captures under the minimum a walk analysis can use are dropped on-device instead of failing later server-side.
* Also published as `2.3.11-core`, the HealthKit-free build (zero HealthKit API references, for hosts with no HealthKit feature — App Review guideline 2.5.1). Versions 2.3.9/2.3.10 were skipped to keep the SDK and UIKit version numbers aligned.

---
## OneStep iOS SDK 2.3.8
###### Release Date: 2026-10-12

### ✨ Features

* **Host apps can receive the SDK's telemetry events**: register an observer to forward the SDK's own telemetry (diagnostics events it already records) into your analytics pipeline.
* **Tag-catalog answers upload as a structured `tag_map`**: recorder tagging answers driven by the server tag catalog are now submitted as a structured map instead of free-form fields.
* **Balance score self-report**: hosts can attach a balance result self-report and custom metadata to a recording after it is saved.
* **One aggregated background-capture report**: background collection now reports one daily `bg_daily_status` summary instead of per-recording log lines, reducing telemetry noise.

### 🐛 Bug Fixes & Reliability

* **Signing out cancels only the SDK's own background task**: logout no longer cancels unrelated background tasks scheduled by the host app.
* **Diagnostics for patients signed in through the app**: the SDK now stores the organization from `connect()` and the heartbeat, so diagnostics are no longer dropped for patients with no org on record.
* Also published as `2.3.8-core`, the HealthKit-free build (zero HealthKit API references, for hosts with no HealthKit feature — App Review guideline 2.5.1). Note: `2.3.7-core` was a core-only interim release with this same content; `2.3.8`/`2.3.8-core` supersede it.

---
## OneStep iOS SDK 2.3.6
###### Release Date: 2026-10-08

### 🐛 Bug Fixes & Reliability

* **The Private data transfer extension now starts**: `OneStepPrivateDataTransfer` shipped as a dynamic framework, and Xcode embeds a package's dynamic framework only in app targets, never in an app extension. The packet-tunnel extension could not load it, so the tunnel never started. It is now a static framework, linked straight into the extension binary; no integration change is needed. Also published as `2.3.6-core`.

---
## OneStep iOS SDK 2.3.5
###### Release Date: 2026-10-08

### 🐛 Bug Fixes & Reliability

* **Version aligned with OneStep UIKit 2.3.5**: no SDK changes since 2.3.4. OneStep UIKit 2.3.5 adds a `OneStepUIKitPrivateDataTransfer` product for the packet-tunnel extension target, so hosts integrating through UIKit can add the Private data transfer tier from a single package. Also published as `2.3.5-core`.

---
## OneStep iOS SDK 2.3.4
###### Release Date: 2026-10-08

### ✨ Features

* **Private data transfer (Network Extension tier)**: a new background tier for patient apps that keeps walk collection running through a packet-tunnel app extension, with no Location Always grant. The extension samples motion while the patient walks, finds walks itself and uploads them, so walks reach OneStep even when the app is not running. It ships as a separate product, `OneStepPrivateDataTransfer`, which the host links into its packet-tunnel **extension** target only. The host app drives consent and the tunnel through `OSTPrivateDataTransfer`: register a controller with `registerController(_:)`, report the profile outcome with `setProfileApproved(_:)`, and opt in with `setEnabled(_:)`. The tier arms only when the patient opted in, the VPN profile is approved, and OneStep has enabled it for your deployment on the server; read `OSTPrivateDataTransfer.isServerEnabled` to decide whether to offer it. See `docs/NETWORK-EXTENSION-TIER.md`.
* **A HealthKit-free "core" build**: this release is also published as `2.3.4-core`, compiled without any HealthKit API references, for hosts with no HealthKit feature that would otherwise be flagged under App Review guideline 2.5.1. Pin `exact: "2.3.4-core"` to use it. The module is still `OneStepSDK`; HealthKit-backed features (daily step aggregates, HealthKit walking bouts and the HealthKit background wake) are unavailable in this build and become no-ops.

---
## OneStep iOS SDK 2.3.1
###### Release Date: 2026-09-23

### 🐛 Bug Fixes & Reliability

* **Dual Task audio is no longer lost when the screen locks**: the voice recording was opened only once the measurement began, by which point the phone is usually already pocketed and iOS refuses to start a microphone capture from the background, so the measurement completed with an empty audio file. The SDK now opens the capture in the foreground at the get-ready step and the measurement adopts it. If no capture is running, the SDK no longer hands back a path to an empty file. The recorder's prepare hook gains a source-compatible overload, so existing conformers keep compiling unchanged. **Note:** the audio now starts before the measurement does, by the spoken instruction plus however long the participant takes to begin (about 22 seconds in testing); if you score the audio against the start of the task, account for this lead-in. The offset is logged as `lead_in_seconds`.
* **Abandoned flows no longer leave audio or hold the microphone**: a recording that no measurement claimed is now deleted, and the audio session is released when the flow is reset, instead of staying active for the life of the process (microphone indicator lit, later sounds declining playback). The SDK also no longer deactivates the shared audio session it does not own, which could silence a host's cues afterwards.
* **Audio interruptions are handled, and failures are logged**: the recorder now reacts to audio-session interruptions such as calls and alarms, and a refused or failed capture is logged with the app state instead of passing silently.
* **A walk no longer inherits the previous Dual Task audio**: the Dual Task file name was never cleared, so a walk recorded after a Dual Task could upload that voice recording under its own measurement.

---
## OneStep iOS SDK 2.3.0
###### Release Date: 2026-09-22

### ✨ Features

* **Background collection without "Location Always"**: a new fallback tier keeps background walk collection running on devices that granted Motion & Fitness but not Location Always. Those devices previously had no background wake source and collected nothing at all. The tier is chosen automatically from the permissions actually granted — no host flag, no user choice — and is limited to patient apps; it never arms in an App Clip or an app extension. It is enabled per deployment from the server, so it stays dormant until OneStep switches it on for you. **Integration required:** forward your `AppDelegate`'s `application(_:handleEventsForBackgroundURLSession:completionHandler:)` to `OneStep.handleEventsForBackgroundURLSession(identifier:completionHandler:)`. A `true` return means the session belongs to the SDK and your app must not call the completion handler itself. It is safe to call before `initialize`, on the same early-launch contract as `registerBGTasks`. See `docs/BACKGROUND-INTEGRATION.md`.
* **Preferences follow the patient, not the device**: settings the SDK keeps on a patient's behalf — starting with walk hallway length — are now stored per patient. `OneStepProtocol` gains `cachedCustomMetadata` for a synchronous read and `updateCustomMetadataOptimistically(_:)` for a write that applies locally right away and syncs to the server in the background. The cache is restored from the server after authentication, so a fresh install recovers preferences the backend already held, and it is cleared when the patient changes so one patient never sees another's. Both members have no-op defaults, so existing conformers keep compiling unchanged.
* **A host can declare it never wants background monitoring**: set `additionalConfigurations["avoidBackgroundMonitoring"]` to guarantee background capture never activates. This closes the silent-restore path, where a historical opt-in stored on a device could revive monitoring on a later launch regardless of the host's intent. Intended for clinician-style hosts that only ever record in the foreground.

### 🐛 Bug Fixes & Reliability

* **Background walks are no longer discarded**: the check deciding whether a background capture contained walking asked CoreMotion for step counts over a window the motion coprocessor had not yet committed. It read zero steps even while the participant was walking, so in practice nearly every capture was thrown away. The check now classifies from the recorded motion itself and keeps the capture when step data is unavailable rather than dropping it, so a genuine walk is preserved.
* **The mock IMU produces a real analysed measurement**: the QA capture hook substituted its data at the uploader — below the recorder's interruption guards and outside the normal encode — so on a simulator the recording was discarded before the substitution could apply, and captures that did upload were scaled wrong and analysed as containing no gait. The capture now goes through the ordinary recorder path, so the gates, telemetry, upload and analysis all see it.
* **Installs can be segmented by host app build**: the SDK now reports the host app's `CFBundleVersion` and `CFBundleShortVersionString` alongside its heartbeat and connect calls. Every iOS install previously landed in a single unidentified bucket, so the effect of an app or SDK rollout could not be measured on iOS.
* **Quieter background logging**: the background tiers' per-wake and per-launch diagnostics were emitted at default level and dominated host logs. They are now counted or emitted at debug level. The events themselves are unchanged and remain available with debug logging enabled.

---
## OneStep iOS SDK 2.2.1
###### Release Date: 2026-09-02

### 🐛 Bug Fixes & Reliability

* **The display-awake hold is always released**: 2.2.0 began holding the idle timer for the length of a recording, but the release was tied to the recording's background task. On a host iOS grants no background execution — an App Clip, for instance — that task is never valid, so the hold was never lifted and the screen stayed awake for the rest of the process. The release is now unconditional, and a hold armed by a new measurement is no longer cleared by the previous one finishing, so the second measurement of a session keeps the display awake as well.

---
## OneStep iOS SDK 2.2.0
###### Release Date: 2026-09-02

### ✨ Features

* **A 3-second minimum for the General Recorder**: a session shorter than 10 seconds used to be discarded with a "recording too short" screen. The General Recorder banks the raw recording rather than analysing it, so it now accepts sessions from 3 seconds; every other activity keeps the 10-second minimum.

### 🐛 Bug Fixes & Reliability

* **The display no longer sleeps during a measurement**: the SDK now holds the idle timer for the length of a recording. A host driving the recorder without OneStep UIKit — an App Clip, for instance — could auto-lock mid-measurement, which suspended the process and left the truncated capture to be discarded as an interrupted recording.
* **A 403 no longer ends the session**: a "not yours" response on a resource the caller cannot reach was reported as an expired session, so hosts that sign the user out on `OSTSessionExpired` did so on a session the server had just authenticated. A 403 is now surfaced as the terminal rejection it is, and the affected request is dropped from the upload queue instead of being retried on every drain. Agent-scoped configuration calls no longer signal expiry either — a genuine expiry still surfaces from the data calls in the same pass.
* **A running measurement is no longer cut short by background monitoring**: a stop or reset raised by the background pipeline could tear down a foreground recording that was still in progress, so the measurement returned a few seconds of another session's data and was then deleted as too short. Stops and resets are now scoped to the session that owns them.
* **Reported duration matches the timer the participant saw**: the persisted duration rounded to the nearest second while a recording timer floors, so a session stopped at 20.6s under a timer reading 00:20 was reported as 21s. Durations now floor, and a completed fixed-length recording still reports its full nominal length.
* **iOS installs are eligible for push notifications again**: the heartbeat never reported the notification permission, so every iOS install was recorded as having notifications disabled and was skipped when push targets were chosen. The permission is now reported on each heartbeat, and cleared again if the grant is revoked.

---
## OneStep iOS SDK 2.1.5
###### Release Date: 2026-08-24

### ✨ Features

* **Generic Recording**: a new `generic_recording` activity for open-ended protocols OneStep does not analyze — it records for up to 30 minutes with a count-up timer and no instructions. The raw recording is uploaded and banked rather than sent to the analysis pipeline, so no score, insight, or summary URL is produced for it; the recording can be re-classified into a real measurement later.
* **A terminal state for uploads with no analysis**: `OSTAnalyzerState.uploadedWithoutAnalysis` reports a recording that was stored successfully without an analysis ever being requested. A stored recording is the success case here — it is not an empty or failed analysis. Adopting this release means handling the new `OSTActivityType` and `OSTAnalyzerState` cases in any exhaustive `switch` over them.

---

## OneStep iOS SDK 2.1.4
###### Release Date: 2026-08-17

### 🐛 Bug Fixes & Reliability

* **Quieter default logging**: the once-per-launch background-launch diagnostic is now emitted at debug level, so it no longer appears in host logs at the default level. The event itself is unchanged and still available when debug logging is enabled.

---

## OneStep iOS SDK 2.1.3
###### Release Date: 2026-08-17

### ✨ Features

* **Prepare a recording before it starts**: a new `prepareForRecording()` arms the recording keep-alive ahead of `start()`, for flows whose recording begins after the participant has already pocketed the phone. Optional and idempotent — existing integrations are unaffected, and OneStep UIKit calls it for you from the get-ready screen.
* **Device context on the heartbeat**: the heartbeat now reports the battery state (unplugged, charging, full) and whether Low Power Mode is on, and no longer reports a placeholder battery level when the device has no reading to give.

### 🐛 Bug Fixes & Reliability

* **Recordings that start in the background are no longer discarded**: when a measurement's recording begins while the app is already backgrounded, the keep-alive can now be armed while the app is still on screen — so the process is no longer suspended part-way through and the truncated recording thrown away, which reached the participant as a connection error with no completion cue. Applies to flows using OneStep UIKit's get-ready screen, or that call `prepareForRecording()` themselves.
* **Silent upload failures are now logged**: a request skipped because the device is offline, and the transport error behind a failed send, were both discarded without a trace. Both are now logged, so an upload that never left the device can be told apart from one that reached the network and failed.
* **Background launches are identifiable**: the SDK now records whether iOS launched the process in the background or the participant opened the app, so gaps in background activity can be diagnosed rather than inferred.

---

## OneStep iOS SDK 2.1.2
###### Release Date: 2026-08-11

### 🐛 Bug Fixes & Reliability

* **No duplicate measurement uploads**: each in-app measurement is now uploaded exactly once, preventing the same recording from being submitted more than once.
* **Upload failures are diagnosable**: network transport errors surfaced during upload are now logged instead of being discarded, so failed submissions can be traced.

---

## OneStep iOS SDK 2.1.1
###### Release Date: 2026-08-05

### ✨ Features

* **Recording window published**: the SDK now exposes the recording's `startedAt` and `willEndAt`, so hosts can render countdown and progress from SDK-owned timing rather than their own clock.
* **Local-first measurement lookup**: `getMeasurement(id:)` now returns locally stored data first and falls back to the remote source only when needed.
* **Activity name on analytics events**: events now carry `activity_name` alongside `activity_type`.

### 🐛 Bug Fixes & Reliability

* **Uploads survive a screen lock**: the post-recording upload now keeps running when the screen locks mid-upload, instead of being cut short.
* **Dependable auto-stop timing**: a recording's automatic stop now re-anchors to the "go" moment reliably, so the captured window matches the requested duration.
* **Guaranteed terminal state on stop**: every `stop()` path now reports a terminal recording state, so hosts no longer observe a recording that never resolves.

---

## OneStep iOS SDK 2.1.0
###### Release Date: 2026-07-28

### ✨ Features

* **Recording markers**: recordings can now carry timestamped markers via a new `addMarker` API, surfaced on the perception as a `markers` array.
* **Imperial display precision**: parameter metadata now includes a dedicated imperial rounding precision, so values shown in imperial units use the precision defined for them rather than a derived one.

### 🐛 Bug Fixes & Reliability

* **Accurate in-app recording duration**: recordings interrupted by the system (backgrounding, screen lock) are now detected reliably — the keep-alive arms without requiring an ambient session, mid-recording sensor gaps are detected, and a recording whose signal is truncated by a suspension is discarded rather than reported with an under-counted duration.
* **Background walks and daily steps sync**: the daily-steps sync cursor now self-heals if it falls out of step, and the fetch cursor only advances once data is safely uploaded — preventing gaps in background activity data.

---

## OneStep iOS SDK 2.0.13
###### Release Date: 2026-07-16

### 🛠️ Distribution Changes

* **Maintenance release**: version alignment with OneStepUIKit 2.0.13. No functional SDK changes.

---

## OneStep iOS SDK 2.0.12
###### Release Date: 2026-07-12

### 🐛 Bug Fixes & Reliability

* **Accurate recording duration**: a completed recording's duration is now rounded to the nearest second instead of being rounded down, so a full 30-second recording is reported as 30s (previously 29s) in summaries and stored data.

---

## OneStep iOS SDK 2.0.11
###### Release Date: 2026-07-08

### 🐛 Bug Fixes & Reliability

* **Thread-safety hardening**: reworked the internal locking around recording and shared state to remove data races under concurrent access.

---

## OneStep iOS SDK 2.0.10
###### Release Date: 2026-07-01

### 🛠️ Distribution Changes

* **Maintenance release**: version alignment with OneStepUIKit 2.0.10. No functional SDK changes.

---

## OneStep iOS SDK 2.0.9
###### Release Date: 2026-06-28

### 🪄 New Features

* **Static Balance Test**: added the `static_balance_test` activity type.
* **Configurable log ingestion**: host apps can opt out of SDK log ingestion via a feature flag and set their own logging identity.

### 🐛 Bug Fixes & Reliability

* **Host-app stability**: removed internal crash-inducing trap sites so SDK errors no longer bring down the host app.
* **Recording resilience**: measurements stay alive when the app is backgrounded or the device locks mid-recording, and truncated/incomplete recordings are discarded rather than saved.
* **Offline self-report**: STS rep-count and TUG duration edits made while offline are queued and synced automatically on reconnect.

---

## OneStep iOS SDK 2.0.8
###### Release Date: 2026-06-23

### 🐛 Bug Fixes & Reliability

* **Correct API base URL**: the default API host is restored to `app.onestep.co`, fixing failed requests for patient and App Clip consumers; expired-session (401) recovery is now non-destructive.
* **Offline recording resilience**: recordings survive a mid-session loss of connectivity — the measurement is kept alive, reported as saved-pending-sync, and reconciled into the local store once uploaded and analyzed.
* **Recording lifecycle**: a recording now finishes before it is persisted, and stale auto-stop timers are re-armed correctly.
* **Quieter offline logging**: expected read-back misses and connectivity-related upload retries no longer emit noisy error logs.

### 🔧 API Adjustments

* **Self-report scoping**: the self-report endpoint (STS reps / TUG duration) is now correctly scoped to the target patient.

---

## OneStep iOS SDK 2.0.6
###### Release Date: 2026-06-11

### 🐛 Bug Fixes & Reliability

* **Recording start/stop hardening**: a new recording now serializes behind the previous stop's cleanup, and stale auto-stop timers are invalidated — preventing a start from racing a still-finishing stop.
* **Wire datetime format**: server-bound datetimes are emitted as naive UTC (no trailing `Z`), matching backend expectations.
* **Offline & localization fixes**: quieter offline logging, and correct date formatting on Arabic-locale devices.
* **Norms with partial surgery context**: `getNorms` now sends surgery context when only the surgery type is known.

### 🔒 Privacy

* **Profile data moved to the Keychain**: patient names are no longer persisted on device, and the remaining personal profile fields are write-only and stored in the Keychain.

### 📚 Documentation

* **Published API documentation**: a DocC documentation site now covers the SDK's public API surface.

---

## OneStep iOS SDK 2.0.5
###### Release Date: 2026-06-08

### 🪄 New Features

* **`motionLab.fetchMeasurement(id:)`**: fetch a single measurement from the server and upsert it into the local store by UUID.
* **Multi-patient clinician support**: `withPatient` and `setPatient(authPatientUuid:)` are now public, and `OSTPatientScope` is `Sendable`.
* **Profile metadata APIs**: `getUserAttributes` and `updateCustomMetadata` are now exposed on the facade and the patient scope.
* **Clinician self-report APIs**: STS / TUG self-report endpoints, with patient-scoped recorder identity.
* **Swift 6 strict-concurrency host support**: `@MainActor` setup and a `Sendable` facade — the SDK builds cleanly for hosts using Swift 6 strict concurrency.

### 🐛 Bug Fixes & Reliability

* **Background-sync overhaul**: actor-based sync coordination, a HealthKit step-count wake source, watchdog-stopped background recordings, a single upload path, and cancellation-aware background tasks for more reliable background capture.
* **Memory & stability fix** for background-sample processing (ported from the 1.6.7 hotfix line).
* **Bounded in-app foreground data flow**: metadata-only reads and more efficient upserts.
* **Background recordings capture walks, not arbitrary motion** (walk gate on by default).

---

## OneStep iOS SDK 2.0.3
###### Release Date: 2026-05-24

### 🪄 New Features

* **Patient administration API** (`PatientAdmin`): new sub-protocol accessed as `OneStep.shared.patientAdmin`, providing patient lifecycle operations for clinician-facing integrations. See `OSTPatientAdmin` for the full surface.
* **Session expiry handling**: SDK now logs the user out automatically when a backend call returns HTTP 401, surfacing a clean unauthenticated state instead of silently retrying.

### 🛠️ Distribution Changes

* **Product renamed**: `OneStepSDKiOS` → `OneStepSDK`. Update your `.product(name: "OneStepSDKiOS", package: "onestep-sdk-ios")` reference to `.product(name: "OneStepSDK", package: "onestep-sdk-ios")`. The `import OneStepSDK` statement is unchanged.
* **Framework now downloaded on resolve**: `Package.swift` switched to a URL-based `binaryTarget`. SwiftPM downloads `OneStepSDK.xcframework.zip` from the GitHub Release on first resolve and verifies it via SHA-256 checksum.

---

## OneStep iOS SDK 2.0.2
###### Release Date: 2026-05-11

### 🔧 API Adjustments

* **Removed `enhancedMode` from the public recording API**: `MotionLab.recorder.startRecording(...)` no longer accepts an `enhancedMode` parameter. Enhanced-mode behavior is now controlled internally based on `MotionLabConfig`. Consumers should remove any `enhancedMode:` arguments from their call sites.

### 📚 Documentation

* Migration guides V1 → V2 published.

---

## OneStep iOS SDK 2.0.1
###### Release Date: 2026-05-11

### 🐛 Bug Fixes

* **Walking-bout duration truncation**: fixed an integer truncation in HealthKit step-bout ingestion that caused `duration_ms` values to be rounded to whole seconds. Bouts are now reported with full millisecond precision, and instantaneous (zero-duration) samples are skipped.
* **History tab sync**: cleared the cached last-modified date on identify so the history view re-syncs measurements from the server on first launch after sign-in, instead of showing stale local-only data.

### 🔧 API Adjustments

* `isIdentified` now returns `false` (rather than throwing) when the SDK is not in an identified state, matching the documented contract.

---

## OneStep iOS SDK 2.0
###### Release Date: 2025-04-13

### ⚠️ Breaking Changes

This is a **major version** with a completely redesigned public API. Migration from SDK 1.7.x is required.

* **Primary entry point changed**: `OSTSDKCore.shared` (property) → `OneStep.shared()` (static method returning `Result<OneStep, OSTError>`)
* **Initialization changed**: The combined `initialize(appId:apiKey:distinctId:...) { }` is replaced by:
  1. `OneStep.initialize(onAuthLost:configuration:)` — **static**, called at app launch, no credentials
  2. `await sdk.setPatient(apiKey:customerPatientId:identityVerification:)` — called after user login (Path A); or `await sdk.setPatient(authPatientUuid:)` for Paths B/C
* **`registerBGTasks()` is now static**: `OneStep.registerBGTasks()` (was an instance method on `OSTSDKCore.shared`)
* **API is now organized into sub-protocols** accessed as **methods** (not properties) returning `Result`:
  - `sdk.motionLab() -> Result<MotionLab, OSTError>` — supervised/on-demand motion recording and measurement management
  - `sdk.monitoring() -> Result<Monitoring, OSTError>` — passive background monitoring and step bouts
  - `sdk.insights() -> Result<Insights, OSTError>` — AI gait analysis, trend analysis, fall risk, and clinical reports
* **Recording access changed**: `getRecordingService()` → `try? sdk.motionLab().get()` → `motionLab.recorder`
* **Measurement queries are synchronous**: `readMotionMeasurements(startTime:endTime:)` → `try motionLab.getMeasurements(request:)`; `readMotionMeasurementById(uuid:)` → `try motionLab.getMeasurement(id:)` (synchronous `throws`, not `async throws`)
* **Background monitoring changed**: `registerBackgroundMonitoring()` → `monitoring.optIn()` + `monitoring.enable(config:)`; `unregisterBackgroundMonitoring()` → `monitoring.optOut()`
* **Auth state changed**: `state` / `statePublisher` with `OneStepState` → `authStateValue` / `authStatePublisher` with `OSTIdentificationState` (`.unidentified`, `.identified(OSTPatientId)`, `.lost(OSTError)`)
* **`logout()` is now async**: returns `Result<Void, OSTError>`
* **`sync()` is now async**: returns `Result<Void, OSTError>`
* **Other renames**:
  - `disconnect()` → `await sdk.logout()`
  - `updateUserAttributes(userAttributes:)` → `await sdk.getPatientAdmin().updateUserAttributes(_:)` (preferred)
  - `setDeviceToken(token:)` → `sdk.updatePushToken(_:)`
  - `handlePushNotification(data:)` → `sdk.handleNotification(_:)` (now returns `Bool`)
  - `deleteMotionMeasurement(by:)` → `await motionLab.deleteMeasurement(id:)`
  - `updateMotionMeasurement(uuid:userInputMetaData:)` → `await motionLab.updateMeasurement(id:userInputMetadata:)`
  - `dailyAggregatedBackgroundWalks(startTime:endTime:)` moved to `monitoring`
  - `getMotionDataService()` moved to `insights`

### 🪄 New Features

* **`Insights` protocol**: trend analysis (`analyzeTrend(for:from:to:)`), fall risk assessment (`assessFallRisk(measurements:)`), and clinical report generation (`generateClinicalReport(measurementIds:includeComparisons:)`)
* **`StepBouts` protocol**: per-bout gait data (cadence, speed, step length, stride length, variability, quality score) with aggregated `StepStatistics` and daily step counts
* **`MonitoringDailySummary`**: richer daily aggregate including gait variability, gait quality score, active/sedentary minutes, hourly step distribution, and baseline comparison
* **`MotionLabConfig`** with built-in presets: `.default`, `.highQuality`, `.fast`, `.research`, `.noGyroscope`
* **`MonitoringConfig`** with built-in presets: `.default`, `.highFrequency`, `.lowFrequency`, `.privacyFocused`, `.research`; new `enrollmentPolicy` property (`.autoEnrollAfterAuth` / `.explicitOptInRequired`)
* **`DeviceCapabilities`**: runtime sensor capability check via `motionLab.checkDeviceCapabilities()`
* **`OSTAnalyserState`**: granular upload/analysis pipeline state (`uploading → queued → analyzing(stage:) → completed → error`)
* **`AnalysisStage`**: six analysis pipeline stages (`preprocessing`, `eventDetection`, `temporalAnalysis`, `spatialAnalysis`, `clinicalScoring`, `finalization`), each with a `progress` and `displayName`
* **`OSTResult<T>`**: type-safe success/failure result wrapper
* **`DailySummariesQuery`**: filterable and sortable query builder for daily summaries, with convenience factories (`.lastDays(_:)`, `.thisWeek()`, `.thisMonth()`, `.highActivityDays(in:)`)
* **`OSTMockIMU`**: inject raw IMU sensor arrays for offline and simulation testing
* **Full mock layer** for unit testing: `MockOneStep`, `MockMotionLab`, `MockMonitoring`, `MockInsights`, `MockStepBouts`
* **`MonitoringBlocker`**: exhaustive set of reasons monitoring may be blocked, each with `displayDescription`, `actionSuggestion`, and `isUserResolvable`
* **`OSTNotificationConfig`**: fine-grained control over which SDK events trigger push notifications
* **`OSTLevelOfAssistance`** and **`OSTAssistiveDevice`** now used in `OSTUserInputMetaData` for richer clinical context
* **`OSTKeychainManager`** keychain key `appId` renamed to `apiKey` (internal)
* **`NSNotification.Name.OSTSessionExpired`**: posted when the user's server session expires

### 🪄 Activity Types Added

* `.twoMinWalk` — Two-Minute Walk Test (2MWT)
* `.stairs` — Stair climbing

---

## OneStep iOS SDK 1.7.1
###### Release Date: 2025-03-04

### 🪄 Enhancements and fixes
* Additional initialization log output for diagnostics

---

## OneStep iOS SDK 1.7.0
###### Release Date: 2025-03-01

### 🪄 New Features
* Two-Minute Walk Test (2MWT) activity type
* Long Walk / extended walking session support

---

## OneStep iOS SDK 1.2.0-rc
###### Release Date: 2025-02-13

### ⚠️ SDK interface changes
* **HealthKit Capability:** The HealthKit capability must be enabled. It is recommended to request authorization for at least step count to ensure compatibility with OneStep features.
* **Background Tasks:** To enable background data sync, add the **"Background Fetch"** execution mode and register `"co.onestep.bgsync"` under **BGTaskSchedulerPermittedIdentifiers** in your app's `Info.plist`.

### 🪄 Enhancements and fixes
* Data is now synced in the background (under certain constraints), reducing delays caused by waiting for the next app launch.
* HealthKit Integration: for daily step counter, walking bouts (experimental), and daily mobility parameters.
* Data sync strategy and background monitoring intensity are now configurable.

---

## OneStep iOS SDK 1.1.0
###### Release Date: 2024-10-08

### ⚠️ SDK interface changes
* SDK initialization changed from async function to a regular function with completion handler
* `OSTMotionMeasurement` — some integer values changed to enums for clearer code
* `ReadMotionMeasurements` — added the ability to specify time scope via `startTime` and `endTime` parameters
* Moved to use UUIDs in all interface functions

### 🪄 Enhancements and fixes
* Fixed foreground recording possible start issue when a background recording is in progress
* Prevent possible sync parallel execution

---

## OneStep iOS SDK 1.0.0
###### Release Date: 2024-08-29

* Initial release
