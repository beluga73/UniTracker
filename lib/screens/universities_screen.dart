import 'package:material_ui/material_ui.dart';

import '../state/app_state.dart';
import 'form_screen.dart';

class UniversitiesScreen extends StatelessWidget {
  const UniversitiesScreen({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    final visible = state.applications;

    return Scaffold(
      appBar: AppBar(title: const Text('My Universities')),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Add university',
        onPressed: () => Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => FormScreen(state: state),
          ),
        ),
        child: const Icon(Icons.add),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (visible.isEmpty) const Text('Nothing to show.'),
          for (final application in visible)
            ListTile(
              title: Text(application.university),
              subtitle: Text(application.programme),
            ),
        ],
      ),
    );
  }
}
