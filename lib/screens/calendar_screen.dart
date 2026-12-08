import 'package:material_ui/material_ui.dart';

import '../state/app_state.dart';
import '../widgets/application_tile.dart';
import '../widgets/colors.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key, required this.state});

  final AppState state;

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  late DateTime _month = DateTime(DateTime.now().year, DateTime.now().month);

  void _move(int months) => setState(
      () => _month = DateTime(_month.year, _month.month + months));

  @override
  Widget build(BuildContext context) {
    final inMonth = widget.state.applications.where((a) {
      final deadline = a.deadline;
      return deadline != null &&
          deadline.year == _month.year &&
          deadline.month == _month.month;
    }).toList()
      ..sort((a, b) => a.deadline!.compareTo(b.deadline!));
    // A day with several deadlines takes the color of the first one.
    final marked = {
      for (final a in inMonth.reversed) a.deadline!.day: universityColor(a),
    };
    final blanks = DateTime(_month.year, _month.month).weekday - 1;
    final days = DateTime(_month.year, _month.month + 1, 0).day;

    return Scaffold(
      appBar: AppBar(title: const Text('Calendar')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        tooltip: 'Previous month',
                        icon: const Icon(Icons.chevron_left),
                        onPressed: () => _move(-1),
                      ),
                      Text(
                        MaterialLocalizations.of(context).formatMonthYear(_month),
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      IconButton(
                        tooltip: 'Next month',
                        icon: const Icon(Icons.chevron_right),
                        onPressed: () => _move(1),
                      ),
                    ],
                  ),
                  GridView.count(
                    crossAxisCount: 7,
                    shrinkWrap: true,
                    padding: EdgeInsets.zero,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      for (final name in ['Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa', 'Su'])
                        Center(child: Text(name)),
                      for (var i = 0; i < blanks; i++) const SizedBox(),
                      for (var day = 1; day <= days; day++)
                        Center(
                          child: marked.containsKey(day)
                              ? CircleAvatar(
                                  radius: 16,
                                  backgroundColor: marked[day],
                                  foregroundColor: Colors.white,
                                  child: Text('$day'),
                                )
                              : Text('$day'),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          if (inMonth.isEmpty) const Text('No deadlines this month.'),
          for (final application in inMonth)
            ApplicationTile(
              state: widget.state,
              application: application,
              showDate: true,
            ),
        ],
      ),
    );
  }
}
