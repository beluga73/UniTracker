import 'package:flutter_test/flutter_test.dart';
import 'package:unitracker/data/reminders.dart';
import 'package:unitracker/data/store.dart';
import 'package:unitracker/models/application.dart';
import 'package:unitracker/models/reminder.dart';
import 'package:unitracker/state/app_state.dart';

class FakeReminders implements Reminders {
  List<Reminder> pending = [];

  @override
  Future<void> replaceAll(List<Reminder> reminders) async {
    pending = reminders;
  }
}

class BrokenReminders implements Reminders {
  @override
  Future<void> replaceAll(List<Reminder> reminders) async {
    throw StateError('no notifications');
  }
}

void main() {
  final now = DateTime(2026, 12, 7, 12);

  Application make({
    int id = 1,
    ApplicationStatus status = ApplicationStatus.preparing,
    DateTime? deadline,
  }) {
    return Application(
      id: id,
      university: 'Bocconi',
      programme: 'MSc Finance',
      status: status,
      deadline: deadline,
    );
  }

  test('reminds 7, 3 and 1 days before at 09:00', () {
    final reminders =
        remindersFor([make(deadline: DateTime(2027, 1, 5))], now);

    expect(reminders.map((r) => r.time), [
      DateTime(2026, 12, 29, 9),
      DateTime(2027, 1, 2, 9),
      DateTime(2027, 1, 4, 9),
    ]);
    expect(reminders.last.title, 'Deadline tomorrow');
    expect(reminders.last.body, 'Bocconi, MSc Finance: 05.01.2027');
  });

  test('skips times that have already passed', () {
    // 3 days before is today at 09:00, which is earlier than [now].
    final reminders =
        remindersFor([make(deadline: DateTime(2026, 12, 10))], now);

    expect(reminders.map((r) => r.time), [DateTime(2026, 12, 9, 9)]);
  });

  test('ignores sent applications and missing deadlines', () {
    final reminders = remindersFor([
      make(
          status: ApplicationStatus.applied, deadline: DateTime(2027, 1, 5)),
      make(id: 2),
    ], now);

    expect(reminders, isEmpty);
  });

  test('keeps the soonest reminders within the iOS limit', () {
    final reminders = remindersFor([
      for (var id = 30; id >= 1; id--)
        make(id: id, deadline: DateTime(2027, 1, id)),
    ], now);

    expect(reminders, hasLength(maxReminders));
    expect(reminders.first.time, DateTime(2026, 12, 25, 9));
    expect(reminders.map((r) => r.id).toSet(), hasLength(maxReminders));
  });

  test('reminders follow saves, status changes and deletes', () async {
    final fake = FakeReminders();
    final state = AppState(MemoryStore(), reminders: fake, now: () => now);
    final deadline = DateTime(2027, 1, 5);

    await state.save(Application(
        university: 'Bocconi', programme: 'MSc', deadline: deadline));
    await state.remindersScheduled;
    expect(fake.pending, hasLength(3));

    final saved = state.applications.single;
    await state.save(saved.copyWith(status: ApplicationStatus.applied));
    await state.remindersScheduled;
    expect(fake.pending, isEmpty);

    await state.save(saved);
    await state.delete(saved.id!);
    await state.remindersScheduled;
    expect(fake.pending, isEmpty);
  });

  testWidgets('a notification failure does not stop saving', (tester) async {
    final state = AppState(MemoryStore(), reminders: BrokenReminders());

    await state.save(const Application(university: 'A', programme: 'MSc'));
    await state.remindersScheduled;

    expect(tester.takeException(), isStateError);
    expect(state.applications, hasLength(1));
  });
}
