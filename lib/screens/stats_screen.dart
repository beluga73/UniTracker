import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../models/application.dart';
import '../state/app_state.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    final total = state.applications.length;
    final priced = state.applications.where((a) => a.tuition != null).toList()
      ..sort((a, b) => b.tuition!.compareTo(a.tuition!));
    final highest = priced.isEmpty ? 0 : max(priced.first.tuition!, 1);
    final rate = state.acceptanceRate;
    final heading = Theme.of(context).textTheme.titleMedium;

    return Scaffold(
      appBar: AppBar(title: const Text('My Statistics')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Application status', style: heading),
          for (final status in ApplicationStatus.values)
            _Bar(
              status.label,
              '${state.count(status)}',
              total == 0 ? 0 : state.count(status) / total,
            ),
          const SizedBox(height: 24),
          Text('Yearly tuition', style: heading),
          if (priced.isEmpty) const Text('No tuition data yet.'),
          for (final application in priced)
            _Bar(
              application.university,
              '€${application.tuition}',
              application.tuition! / highest,
            ),
          const SizedBox(height: 24),
          Text('Acceptance rate', style: heading),
          Text(rate == null ? 'No decisions yet.' : '${(rate * 100).round()}%'),
        ],
      ),
    );
  }
}

class _Bar extends StatelessWidget {
  const _Bar(this.label, this.value, this.fraction);

  final String label;
  final String value;
  final double fraction;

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
          LinearProgressIndicator(value: fraction),
        ],
      ),
    );
  }
}
