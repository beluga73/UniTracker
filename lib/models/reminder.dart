import 'application.dart';

/// A notification to show at [time], in the phone's local time.
class Reminder {
  const Reminder({
    required this.id,
    required this.time,
    required this.title,
    required this.body,
  });

  final int id;
  final DateTime time;
  final String title;
  final String body;
}

/// iOS keeps at most 64 pending notifications per app.
const maxReminders = 64;

/// Reminders at 09:00, 7, 3 and 1 days before each unsent deadline.
/// Only times after [now] are returned, soonest first.
List<Reminder> remindersFor(List<Application> applications, DateTime now) {
  final result = <Reminder>[];
  for (final application in applications) {
    final deadline = application.deadline;
    if (deadline == null || !application.isUnsent) continue;
    for (final days in const [7, 3, 1]) {
      final time =
          DateTime(deadline.year, deadline.month, deadline.day - days, 9);
      if (!time.isAfter(now)) continue;
      result.add(Reminder(
        id: application.id! * 10 + days,
        time: time,
        title: days == 1 ? 'Deadline tomorrow' : 'Deadline in $days days',
        body: '${application.university}, ${application.programme}: '
            '${formatDate(deadline)}',
      ));
    }
  }
  result.sort((a, b) => a.time.compareTo(b.time));
  return result.take(maxReminders).toList();
}
