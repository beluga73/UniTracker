import 'package:material_ui/material_ui.dart';

import '../models/application.dart';
import '../state/app_state.dart';
import '../widgets/colors.dart';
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

  Future<void> _addDocument(
      BuildContext context, Application application) async {
    var name = '';
    final added = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add document'),
        content: TextField(
          autofocus: true,
          onChanged: (value) => name = value,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Add'),
          ),
        ],
      ),
    );
    if (added != true || name.trim().isEmpty) return;
    await state.save(application.copyWith(
      documents: [...application.documents, DocumentItem(name.trim())],
    ));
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
        final color = universityColor(application);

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
              Card(
                color: color,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(application.university,
                          style: Theme.of(context)
                              .textTheme
                              .headlineSmall
                              ?.copyWith(color: Colors.white)),
                      Text(
                        [application.city, application.country]
                            .where((part) => part.isNotEmpty)
                            .join(', '),
                        style: const TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      _Row('Programme', application.programme),
                      _Row('Duration', application.duration),
                      _Row('Tuition', tuition == null ? '' : '€$tuition'),
                      _Row('Scholarship',
                          '${application.scholarshipPercent}%'),
                      _Row(
                          'Final tuition',
                          tuition == null
                              ? ''
                              : '€${application.finalTuition}'),
                      _Row('Deadline',
                          deadline == null ? '' : formatDate(deadline)),
                      _Row('Website', application.website),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text('Status', style: Theme.of(context).textTheme.titleMedium),
              Wrap(
                spacing: 8,
                children: [
                  for (final status in ApplicationStatus.values)
                    ChoiceChip(
                      label: Text(status.label),
                      selectedColor:
                          statusColor(status).withValues(alpha: 0.25),
                      selected: application.status == status,
                      onSelected: (_) =>
                          state.save(application.copyWith(status: status)),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Documents: ${application.documentsReady} of '
                              '${application.documents.length} ready',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                          ),
                          Text(
                            '${(application.documentProgress * 100).round()}%',
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(color: color),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      LinearProgressIndicator(
                        value: application.documentProgress,
                        color: color,
                        backgroundColor: color.withValues(alpha: 0.15),
                        minHeight: 8,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ],
                  ),
                ),
              ),
              Card(
                child: Column(
                  children: [
                    for (var i = 0; i < application.documents.length; i++)
                      CheckboxListTile(
                        title: Text(
                          application.documents[i].name,
                          style: application.documents[i].done
                              ? const TextStyle(
                                  decoration: TextDecoration.lineThrough,
                                  color: Colors.grey,
                                )
                              : null,
                        ),
                        value: application.documents[i].done,
                        activeColor: color,
                        checkboxShape: const CircleBorder(),
                        controlAffinity: ListTileControlAffinity.leading,
                        onChanged: (_) {
                          final documents = [...application.documents];
                          documents[i] = documents[i].toggled();
                          state.save(
                              application.copyWith(documents: documents));
                        },
                      ),
                  ],
                ),
              ),
              TextButton.icon(
                onPressed: () => _addDocument(context, application),
                icon: const Icon(Icons.add),
                label: const Text('Add document'),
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
