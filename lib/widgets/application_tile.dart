import 'package:material_ui/material_ui.dart';

import '../models/application.dart';
import '../screens/details_screen.dart';
import '../state/app_state.dart';
import 'colors.dart';

class ApplicationTile extends StatelessWidget {
  const ApplicationTile({
    super.key,
    required this.state,
    required this.application,
    this.trailing,
    this.showDate = false,
  });

  final AppState state;
  final Application application;

  /// Shown on the right; defaults to the application status.
  final String? trailing;

  /// Show the deadline in the badge instead of the university's initial.
  final bool showDate;

  @override
  Widget build(BuildContext context) {
    final text = trailing;

    return Card(
      child: ListTile(
        leading: _Badge(application, showDate: showDate),
        title: Text(application.university),
        subtitle: Text(application.programme),
        trailing: text != null
            ? Text(
                text,
                style: TextStyle(
                  color: universityColor(application),
                  fontWeight: FontWeight.bold,
                ),
              )
            : _StatusPill(application.status),
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) =>
                DetailsScreen(state: state, applicationId: application.id!),
          ),
        ),
      ),
    );
  }
}

const _months = [
  'JAN', 'FEB', 'MAR', 'APR', 'MAY', 'JUN', //
  'JUL', 'AUG', 'SEP', 'OCT', 'NOV', 'DEC',
];

class _Badge extends StatelessWidget {
  const _Badge(this.application, {required this.showDate});

  final Application application;
  final bool showDate;

  @override
  Widget build(BuildContext context) {
    final deadline = application.deadline;
    const style = TextStyle(color: Colors.white, fontWeight: FontWeight.bold);

    return Container(
      width: 44,
      height: 48,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: universityColor(application),
        borderRadius: BorderRadius.circular(10),
      ),
      child: showDate && deadline != null
          ? FittedBox(
              child: Column(
                children: [
                  Text('${deadline.day}',
                      style: style.copyWith(fontSize: 18)),
                  Text(_months[deadline.month - 1],
                      style: style.copyWith(fontSize: 11)),
                ],
              ),
            )
          : Text(
              application.university.characters.first.toUpperCase(),
              style: style.copyWith(fontSize: 20),
            ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill(this.status);

  final ApplicationStatus status;

  @override
  Widget build(BuildContext context) {
    final color = statusColor(status);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status.label,
        style: TextStyle(color: color, fontWeight: FontWeight.bold),
      ),
    );
  }
}
