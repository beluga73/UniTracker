import '../models/reminder.dart';

/// Schedules notifications. The app uses the phone's, tests use a fake.
abstract class Reminders {
  /// Drops everything still pending and schedules [reminders] instead.
  Future<void> replaceAll(List<Reminder> reminders);
}
