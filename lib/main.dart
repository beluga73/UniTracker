import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'data/local_reminders.dart';
import 'data/sqlite_store.dart';
import 'state/app_state.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final state = AppState(
    await SqliteStore.open(),
    reminders: LocalReminders(),
  );
  await state.load();
  runApp(UniTrackerApp(state: state));
}
