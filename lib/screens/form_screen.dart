import 'package:material_ui/material_ui.dart';

import '../models/application.dart';
import '../state/app_state.dart';

/// Adds a new application, or edits [existing].
class FormScreen extends StatefulWidget {
  const FormScreen({super.key, required this.state, this.existing});

  final AppState state;
  final Application? existing;

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();

  late final _university =
      TextEditingController(text: widget.existing?.university);
  late final _programme =
      TextEditingController(text: widget.existing?.programme);
  late final _city = TextEditingController(text: widget.existing?.city);
  late final _country = TextEditingController(text: widget.existing?.country);
  late final _tuition =
      TextEditingController(text: widget.existing?.tuition?.toString());
  late final _duration =
      TextEditingController(text: widget.existing?.duration);
  late final _scholarship = TextEditingController(
      text: '${widget.existing?.scholarshipPercent ?? 0}');
  late final _website = TextEditingController(text: widget.existing?.website);
  late DateTime? _deadline = widget.existing?.deadline;

  @override
  void dispose() {
    for (final controller in [
      _university,
      _programme,
      _city,
      _country,
      _tuition,
      _duration,
      _scholarship,
      _website,
    ]) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> _pickDeadline() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _deadline ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked != null && mounted) setState(() => _deadline = picked);
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final existing = widget.existing;
    await widget.state.save(Application(
      id: existing?.id,
      university: _university.text.trim(),
      programme: _programme.text.trim(),
      city: _city.text.trim(),
      country: _country.text.trim(),
      status: existing?.status ?? ApplicationStatus.wishlist,
      tuition: int.tryParse(_tuition.text.trim()),
      duration: _duration.text.trim(),
      deadline: _deadline,
      scholarshipPercent: int.tryParse(_scholarship.text.trim()) ?? 0,
      website: _website.text.trim(),
      documents: existing?.documents ?? defaultDocuments,
    ));
    if (mounted) Navigator.of(context).pop();
  }

  String? _required(String? value) =>
      (value == null || value.trim().isEmpty) ? 'Required' : null;

  String? _wholeNumber(String? value, {int? max}) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return null;
    final number = int.tryParse(text);
    if (number == null || number < 0) return 'Enter a whole number';
    if (max != null && number > max) return 'At most $max';
    return null;
  }

  Widget _field(
    String key,
    String label,
    TextEditingController controller, {
    String? Function(String?)? validator,
    TextInputType? keyboardType,
  }) {
    return TextFormField(
      key: Key(key),
      controller: controller,
      decoration: InputDecoration(labelText: label),
      validator: validator,
      keyboardType: keyboardType,
    );
  }

  @override
  Widget build(BuildContext context) {
    final deadline = _deadline;

    return Scaffold(
      appBar: AppBar(
        title: Text(
            widget.existing == null ? 'Add university' : 'Edit university'),
        actions: [
          TextButton(onPressed: _save, child: const Text('Save')),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _field('university', 'University', _university,
                  validator: _required),
              _field('programme', 'Programme', _programme,
                  validator: _required),
              _field('city', 'City', _city),
              _field('country', 'Country', _country),
              _field('tuition', 'Tuition per year (EUR)', _tuition,
                  validator: _wholeNumber,
                  keyboardType: TextInputType.number),
              _field('scholarship', 'Scholarship (%)', _scholarship,
                  validator: (v) => _wholeNumber(v, max: 100),
                  keyboardType: TextInputType.number),
              _field('duration', 'Duration', _duration),
              _field('website', 'Website', _website,
                  keyboardType: TextInputType.url),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Deadline'),
                subtitle: Text(
                    deadline == null ? 'Not set' : formatDate(deadline)),
                trailing: const Icon(Icons.event),
                onTap: _pickDeadline,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
