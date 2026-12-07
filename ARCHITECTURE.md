# Architecture

| Folder | Contents |
|---|---|
| `lib/models/` | Pure Dart data classes and date helpers |
| `lib/data/` | `Store` interface (SQLite, in-memory) and `Reminders` interface (phone notifications) |
| `lib/state/` | `AppState` (`ChangeNotifier`): the only way screens change data |
| `lib/screens/` | One file per screen |
| `lib/widgets/` | Widgets shared between screens |

Flow: screen → `AppState` → `Store`, then `AppState` reloads and notifies.

Reminders: after every reload, `AppState` replaces all pending notifications
with the ones `remindersFor` (in `lib/models/reminder.dart`) calculates. This
runs in the background, so a notification error cannot block saving.

Database: `applications` (one row per university and programme) and
`documents` (checklist rows, deleted with their application).

Decisions: `docs/decisions/`.
