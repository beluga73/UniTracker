import 'package:flutter_test/flutter_test.dart';
import 'package:unitracker/models/application.dart';

void main() {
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
