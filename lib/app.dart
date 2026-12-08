import 'package:material_ui/material_ui.dart';

import 'screens/calendar_screen.dart';
import 'screens/home_screen.dart';
import 'screens/stats_screen.dart';
import 'screens/universities_screen.dart';
import 'state/app_state.dart';

class UniTrackerApp extends StatelessWidget {
  const UniTrackerApp({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UniTracker',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF4F55AD)),
        scaffoldBackgroundColor: const Color(0xFFF1F4FA),
        appBarTheme: const AppBarThemeData(
          backgroundColor: Color(0xFFF1F4FA),
          foregroundColor: Color(0xFF222B4A),
        ),
        cardTheme: const CardThemeData(color: Colors.white, elevation: 0),
      ),
      home: _Shell(state: state),
    );
  }
}

class _Shell extends StatefulWidget {
  const _Shell({required this.state});

  final AppState state;

  @override
  State<_Shell> createState() => _ShellState();
}

class _ShellState extends State<_Shell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListenableBuilder(
        listenable: widget.state,
        builder: (context, _) => switch (_index) {
          0 => HomeScreen(state: widget.state),
          1 => UniversitiesScreen(state: widget.state),
          2 => CalendarScreen(state: widget.state),
          _ => StatsScreen(state: widget.state),
        },
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (index) => setState(() => _index = index),
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.home_outlined), label: 'Home'),
          NavigationDestination(
              icon: Icon(Icons.school_outlined), label: 'Universities'),
          NavigationDestination(
              icon: Icon(Icons.calendar_month_outlined), label: 'Calendar'),
          NavigationDestination(
              icon: Icon(Icons.bar_chart_outlined), label: 'Stats'),
        ],
      ),
    );
  }
}
