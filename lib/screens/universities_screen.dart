import 'package:material_ui/material_ui.dart';

import '../state/app_state.dart';

class UniversitiesScreen extends StatelessWidget {
  const UniversitiesScreen({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    final visible = state.applications;

    return Scaffold(
      appBar: AppBar(title: const Text('My Universities')),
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
