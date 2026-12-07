import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:unitracker/app.dart';
import 'package:unitracker/data/store.dart';
import 'package:unitracker/models/application.dart';
import 'package:unitracker/state/app_state.dart';

/// Starts the app on a tall screen, so long lists are fully built.
Future<AppState> start(
  WidgetTester tester, [
  List<Application> seed = const [],
]) async {
  tester.view.physicalSize = const Size(800, 2000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  final state = AppState(MemoryStore());
  for (final application in seed) {
    await state.save(application);
  }
  await tester.pumpWidget(UniTrackerApp(state: state));
  return state;
}

Future<void> tap(WidgetTester tester, Finder finder) async {
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

const bocconi = Application(university: 'Bocconi', programme: 'MSc Finance');

void main() {
  testWidgets('a university can be added', (tester) async {
    await tester.pumpWidget(UniTrackerApp(state: AppState(MemoryStore())));

    await tester.tap(find.byIcon(Icons.school_outlined));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Add university'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('university')), 'Bocconi');
    await tester.enterText(find.byKey(const Key('programme')), 'MSc Finance');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('Bocconi'), findsOneWidget);
  });

  testWidgets('a university can be edited and deleted', (tester) async {
    final state = await start(tester, [bocconi]);
    await tap(tester, find.byIcon(Icons.school_outlined));
    await tap(tester, find.text('Bocconi'));

    await tap(tester, find.byTooltip('Edit'));
    await tester.enterText(find.byKey(const Key('programme')), 'MSc Data');
    await tap(tester, find.text('Save'));
    expect(state.applications.single.programme, 'MSc Data');

    await tap(tester, find.byTooltip('Delete'));
    await tap(tester, find.text('Delete'));
    expect(state.applications, isEmpty);
    expect(find.text('Nothing to show.'), findsOneWidget);
  });

  testWidgets('a missing name or programme saves nothing', (tester) async {
    final state = await start(tester);
    await tap(tester, find.byIcon(Icons.school_outlined));
    await tap(tester, find.byTooltip('Add university'));
    await tap(tester, find.text('Save'));

    expect(find.text('Required'), findsNWidgets(2));
    expect(state.applications, isEmpty);
  });

  testWidgets('a scholarship above 100% is rejected', (tester) async {
    final state = await start(tester);
    await tap(tester, find.byIcon(Icons.school_outlined));
    await tap(tester, find.byTooltip('Add university'));
    await tester.enterText(find.byKey(const Key('university')), 'Bocconi');
    await tester.enterText(find.byKey(const Key('programme')), 'MSc Finance');
    await tester.enterText(find.byKey(const Key('scholarship')), '101');
    await tap(tester, find.text('Save'));

    expect(find.text('At most 100'), findsOneWidget);
    expect(state.applications, isEmpty);
  });

  testWidgets('status can be changed and filtered by', (tester) async {
    await start(tester, [
      bocconi,
      const Application(university: 'Delft', programme: 'MSc CS'),
    ]);
    await tap(tester, find.byIcon(Icons.school_outlined));
    await tap(tester, find.text('Bocconi'));
    await tap(tester, find.widgetWithText(ChoiceChip, 'Applied'));
    await tap(tester, find.byType(BackButton));
    await tap(tester, find.widgetWithText(ChoiceChip, 'Applied'));

    expect(find.text('Bocconi'), findsOneWidget);
    expect(find.text('Delft'), findsNothing);
  });

  testWidgets('ticking a document updates the ready count', (tester) async {
    final state = await start(tester, [bocconi]);
    await tap(tester, find.byIcon(Icons.school_outlined));
    await tap(tester, find.text('Bocconi'));
    await tap(tester, find.text('Passport'));

    expect(find.text('Documents: 1 of 8 ready'), findsOneWidget);
    expect(state.applications.single.documentsReady, 1);
  });

  testWidgets('one day left is written in the singular', (tester) async {
    final now = DateTime.now();
    await start(tester, [
      Application(
        university: 'Bocconi',
        programme: 'MSc Finance',
        deadline: DateTime(now.year, now.month, now.day + 1),
      ),
    ]);

    expect(find.text('1 day'), findsOneWidget);
  });

  testWidgets('the calendar marks days with a deadline', (tester) async {
    final now = DateTime.now();
    await start(tester, [
      Application(
        university: 'Bocconi',
        programme: 'MSc Finance',
        deadline: DateTime(now.year, now.month, 15),
      ),
    ]);
    await tap(tester, find.byIcon(Icons.calendar_month_outlined));

    expect(find.widgetWithText(CircleAvatar, '15'), findsOneWidget);
    expect(find.byType(CircleAvatar), findsOneWidget);
  });
}
