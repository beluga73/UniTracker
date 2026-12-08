import 'package:material_ui/material_ui.dart';

import '../models/application.dart';
import '../state/app_state.dart';
import '../widgets/application_tile.dart';
import '../widgets/colors.dart';
import 'form_screen.dart';

class UniversitiesScreen extends StatefulWidget {
  const UniversitiesScreen({super.key, required this.state});

  final AppState state;

  @override
  State<UniversitiesScreen> createState() => _UniversitiesScreenState();
}

class _UniversitiesScreenState extends State<UniversitiesScreen> {
  String _query = '';
  ApplicationStatus? _status;

  bool _matches(Application application) {
    final text = '${application.university} ${application.programme} '
            '${application.city} ${application.country}'
        .toLowerCase();
    return text.contains(_query.toLowerCase()) &&
        (_status == null || application.status == _status);
  }

  @override
  Widget build(BuildContext context) {
    final visible = widget.state.applications.where(_matches).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('My Universities')),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Add university',
        onPressed: () => Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => FormScreen(state: widget.state),
          ),
        ),
        child: const Icon(Icons.add),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.search),
              hintText: 'Search universities...',
            ),
            onChanged: (value) => setState(() => _query = value),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: [
              ChoiceChip(
                label: const Text('All'),
                selected: _status == null,
                onSelected: (_) => setState(() => _status = null),
              ),
              for (final status in ApplicationStatus.values)
                ChoiceChip(
                  label: Text(status.label),
                  selectedColor: statusColor(status).withValues(alpha: 0.25),
                  selected: _status == status,
                  onSelected: (_) => setState(() => _status = status),
                ),
            ],
          ),
          const SizedBox(height: 8),
          if (visible.isEmpty) const Text('Nothing to show.'),
          for (final application in visible)
            ApplicationTile(state: widget.state, application: application),
        ],
      ),
    );
  }
}
