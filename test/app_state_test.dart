import 'package:flutter_test/flutter_test.dart';
import 'package:unitracker/data/store.dart';
import 'package:unitracker/models/application.dart';
import 'package:unitracker/state/app_state.dart';

void main() {
  final today = DateTime(2026, 12, 7);

  Application make(
    String name, {
    ApplicationStatus status = ApplicationStatus.preparing,
    DateTime? deadline,
  }) {
    return Application(
      university: name,
      programme: 'MSc',
      status: status,
      deadline: deadline,
    );
  }

  test('upcoming lists unsent future deadlines, soonest first', () async {
    final state = AppState(MemoryStore());
    await state.save(make('Later', deadline: DateTime(2027, 3, 1)));
    await state.save(make('Sooner', deadline: DateTime(2027, 1, 1)));
    await state.save(make('Past', deadline: DateTime(2026, 1, 1)));
    await state.save(make('Sent',
        status: ApplicationStatus.applied, deadline: DateTime(2027, 2, 1)));

    expect(state.upcoming(today).map((a) => a.university),
        ['Sooner', 'Later']);
  });

  test('acceptance rate counts only received decisions', () async {
    final state = AppState(MemoryStore());
    await state.save(make('A'));
    expect(state.acceptanceRate, isNull);

    await state.save(make('B', status: ApplicationStatus.accepted));
    await state.save(make('C', status: ApplicationStatus.rejected));
    expect(state.acceptanceRate, 0.5);
  });

  test('delete removes the application', () async {
    final state = AppState(MemoryStore());
    await state.save(make('A'));
    await state.delete(state.applications.single.id!);
    expect(state.applications, isEmpty);
  });

  test('final tuition applies the scholarship', () {
    const application = Application(
      university: 'A',
      programme: 'MSc',
      tuition: 8000,
      scholarshipPercent: 25,
    );
    expect(application.finalTuition, 6000);
  });
}
