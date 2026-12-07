# Notes

## 2026-12-07

- First version written by an AI coding agent (Claude Code) in one pass.
- Added deadline reminders, with the Android and iOS setup they need.
- Moved from `flutter/material.dart` to `material_ui`, which cleared the 10
  deprecation notices that failed CI.
- New packages, chosen by the agent after the user left the choice to it:
  `material_ui`, `flutter_local_notifications`, `timezone`, and
  `sqflite_common_ffi` (tests only).
- Added tests for the acceptance criteria, reminders and SQLite storage.
- Fixed Home showing "1 days".
- `flutter analyze`: no issues. `flutter test`: 21 tests pass.
- 2026-12-08: Xcode 27.2 installed. The app builds and opens on the iPhone 17
  simulator (home screen checked). Not yet clicked through there, and no real
  notification has been seen.
- Not run on a real phone. The Android build is untested (no Android SDK).
- Not built: university comparison, login.
