import 'package:flutter_test/flutter_test.dart';
import 'package:unitracker/data/store.dart';
import 'package:unitracker/models/application.dart';
import 'package:unitracker/state/app_state.dart';

void main() {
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
