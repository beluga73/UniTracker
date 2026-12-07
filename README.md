# UniTracker

A mobile app that helps students manage university applications in one place:
universities and programmes, application status, required documents and
deadlines. It sends a reminder 7, 3 and 1 days before a deadline.

## Stack

Flutter, Dart, SQLite (`sqflite`), local notifications
(`flutter_local_notifications`), GitHub Actions. Android and iOS only.

## Run on the iPhone simulator

Needs Flutter and Xcode with the iOS platform downloaded. Run from the project
folder:

```sh
xcrun simctl boot "iPhone 17"   # start the virtual iPhone
open /Applications/Xcode.app/Contents/Applications/DeviceHub.app   # show it
flutter run -d iPhone           # build, install and open the app
```

"Unable to boot device in current state: Booted" means it is already on.

While `flutter run` is running: `r` reloads code changes, `R` restarts the app,
`q` quits.

`xcrun simctl list devices available` lists the other virtual devices.

## Check

```sh
flutter pub get   # install packages listed in pubspec.yaml
flutter analyze
flutter test
```

---

_Learning example: the code was written with Claude Code, and the commit history, authors and dates are simulated._
