import 'package:material_ui/material_ui.dart';

import '../models/application.dart';
import '../state/app_state.dart';
import '../widgets/application_tile.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    final upcoming = state.upcoming(today);

    return Scaffold(
      appBar: AppBar(title: const Text('UniTracker')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              _Counter('Universities', state.applications.length),
              _Counter('Sent', state.sent),
              _Counter('Accepted', state.count(ApplicationStatus.accepted)),
            ],
          ),
          const SizedBox(height: 24),
          Text('Upcoming deadlines',
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          if (upcoming.isEmpty) const Text('No upcoming deadlines.'),
          for (final application in upcoming.take(5))
            ApplicationTile(
              state: state,
              application: application,
              trailing: _daysLeft(daysUntil(application.deadline!, today)),
            ),
        ],
      ),
    );
  }
}

String _daysLeft(int days) => days == 1 ? '1 day' : '$days days';

class _Counter extends StatelessWidget {
  const _Counter(this.label, this.value);

  final String label;
  final int value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              Text('$value',
                  style: Theme.of(context).textTheme.headlineMedium),
              Text(label, textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }
}
