import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../models/application.dart';
import '../state/app_state.dart';
import '../widgets/colors.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    final total = state.applications.length;
    final priced = state.applications.where((a) => a.tuition != null).toList()
      ..sort((a, b) => b.tuition!.compareTo(a.tuition!));
    final highest = priced.isEmpty ? 0 : max(priced.first.tuition!, 1);
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('My Statistics')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _Section('Application status', [
            Row(
              children: [
                SizedBox.square(
                  dimension: 130,
                  child: CustomPaint(
                    painter: _Donut([
                      for (final status in ApplicationStatus.values)
                        (state.count(status), statusColor(status)),
                    ]),
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('$total', style: text.headlineMedium),
                          Text('Universities', style: text.labelSmall),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 24),
                Expanded(
                  child: Column(
                    children: [
                      for (final status in ApplicationStatus.values)
                        _Legend(status, state.count(status)),
                    ],
                  ),
                ),
              ],
            ),
          ]),
          _Section('Yearly tuition', [
            if (priced.isEmpty) const Text('No tuition data yet.'),
            for (final application in priced)
              _Bar(
                application.university,
                '€${application.tuition}',
                application.tuition! / highest,
                universityColor(application),
              ),
          ]),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section(this.title, this.children);

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            ...children,
          ],
        ),
      ),
    );
  }
}

/// A ring split by the share of each count.
class _Donut extends CustomPainter {
  const _Donut(this.parts);

  final List<(int, Color)> parts;

  @override
  void paint(Canvas canvas, Size size) {
    const width = 20.0;
    final area = (Offset.zero & size).deflate(width / 2);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = width
      ..color = const Color(0xFFE6E9F0);
    final total = parts.fold(0, (sum, part) => sum + part.$1);
    if (total == 0) {
      canvas.drawArc(area, 0, 2 * pi, false, paint);
      return;
    }
    var start = -pi / 2;
    for (final (count, color) in parts) {
      final sweep = 2 * pi * count / total;
      canvas.drawArc(area, start, sweep, false, paint..color = color);
      start += sweep;
    }
  }

  @override
  bool shouldRepaint(_Donut oldDelegate) => true;
}

class _Legend extends StatelessWidget {
  const _Legend(this.status, this.count);

  final ApplicationStatus status;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Icon(Icons.circle, size: 12, color: statusColor(status)),
          const SizedBox(width: 8),
          Expanded(child: Text(status.label)),
          Text('$count'),
        ],
      ),
    );
  }
}

class _Bar extends StatelessWidget {
  const _Bar(this.label, this.value, this.fraction, this.color);

  final String label;
  final String value;
  final double fraction;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(child: Text(label)),
              Text(value),
            ],
          ),
          const SizedBox(height: 4),
          LinearProgressIndicator(
            value: fraction,
            color: color,
            backgroundColor: color.withValues(alpha: 0.15),
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          ),
        ],
      ),
    );
  }
}
