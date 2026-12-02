import 'package:material_ui/material_ui.dart';

import '../models/application.dart';
import '../state/app_state.dart';
import 'form_screen.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({
    super.key,
    required this.state,
    required this.applicationId,
  });

  final AppState state;
  final int applicationId;

  Future<void> _delete(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete this application?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    Navigator.of(context).pop();
    await state.delete(applicationId);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        final application = state.byId(applicationId);
        if (application == null) return const Scaffold();
        final deadline = application.deadline;
        final tuition = application.tuition;

        return Scaffold(
          appBar: AppBar(
            actions: [
              IconButton(
                tooltip: 'Edit',
                icon: const Icon(Icons.edit_outlined),
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) =>
                        FormScreen(state: state, existing: application),
                  ),
                ),
              ),
              IconButton(
                tooltip: 'Delete',
                icon: const Icon(Icons.delete_outline),
                onPressed: () => _delete(context),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(application.university,
                  style: Theme.of(context).textTheme.headlineSmall),
              Text([application.city, application.country]
                  .where((part) => part.isNotEmpty)
                  .join(', ')),
              const SizedBox(height: 16),
              _Row('Programme', application.programme),
              _Row('Duration', application.duration),
              _Row('Tuition', tuition == null ? '' : '€$tuition'),
              _Row('Scholarship', '${application.scholarshipPercent}%'),
              _Row('Final tuition',
                  tuition == null ? '' : '€${application.finalTuition}'),
              _Row('Deadline', deadline == null ? '' : formatDate(deadline)),
              _Row('Website', application.website),
              const SizedBox(height: 16),
              Text('Status', style: Theme.of(context).textTheme.titleMedium),
              Wrap(
                spacing: 8,
                children: [
                  for (final status in ApplicationStatus.values)
                    ChoiceChip(
                      label: Text(status.label),
                      selected: application.status == status,
                      onSelected: (_) =>
                          state.save(application.copyWith(status: status)),
                    ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _Row extends StatelessWidget {
  const _Row(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 120, child: Text(label)),
          Expanded(child: Text(value.isEmpty ? '—' : value)),
        ],
      ),
    );
  }
}
