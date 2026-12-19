# Hands Off

A free, open-source Mac menu bar app that spots your hand moving to your face and nudges you to stop.

It's for anyone trying to cut down on hair pulling (trichotillomania), skin picking, nail biting or just touching their face without noticing.

**[Download for macOS](https://github.com/cristianrgreco/HandsOff/releases/latest/download/HandsOff.dmg)** (macOS 13 or later, Apple Silicon and Intel)

https://github.com/user-attachments/assets/1e74f34b-ca11-4589-bf58-7ac76c2fe794

## Features
- **Alerts your way:** a sound, a notification banner, a flashing red screen, or any mix of them.
- **Adjustable:** choose the camera and how close your hand can get before it alerts.
- **Snooze:** pause alerts for 1, 5 or 15 minutes.
- **Stats:** touches today, plus a chart by hour, day or week.
- **Light on battery:** checks less often on battery and in low power mode, and stops when the screen locks.

## Privacy
Everything runs on your Mac. Hands Off finds your face and hands using the webcam, and never stores or uploads video or images.

## Installation
1. [Download the DMG](https://github.com/cristianrgreco/HandsOff/releases/latest/download/HandsOff.dmg), open it, and drag **HandsOff** to **Applications**.
2. Open the app. If macOS blocks it, go to **System Settings → Privacy & Security** and click **Open Anyway**.
3. Click the hand icon in the menu bar, press **Start**, and allow camera access.

## Local development
Build requirements (only needed when building from source):
- macOS 13+
- Xcode + Command Line Tools
- `xcodegen` (install via Homebrew: `brew install xcodegen`)

Scripts:
- `./scripts/gen_project.sh` — generate the Xcode project
- `./scripts/build.sh DEBUG|RELEASE [BUILD_SETTING=value ...]` — build Debug or Release
- `./scripts/run.sh DEBUG|RELEASE` — run Debug or Release
- `./scripts/relaunch.sh DEBUG|RELEASE` — relaunch Debug or Release
- `./scripts/build_and_run.sh DEBUG|RELEASE` — build + relaunch Debug or Release
- `./scripts/test.sh` — run tests

## Releasing
Publishing a GitHub release builds the app and attaches `HandsOff.dmg`. The app's version comes from the release tag.

Builds are signed and notarized when these repository secrets are set, and unsigned otherwise:

| Secret | Value |
| --- | --- |
| `MACOS_CERTIFICATE_P12` | "Developer ID Application" certificate and key, exported as `.p12` and base64-encoded |
| `MACOS_CERTIFICATE_PASSWORD` | Password for the `.p12` |
| `APPLE_ID` | Apple Account email |
| `APPLE_TEAM_ID` | Apple Developer team ID |
| `APPLE_APP_PASSWORD` | App-specific password for that Apple Account |

## License
[MIT](LICENSE)
