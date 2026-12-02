import 'package:material_ui/material_ui.dart';

import '../models/application.dart';
import '../screens/details_screen.dart';
import '../state/app_state.dart';

class ApplicationTile extends StatelessWidget {
  const ApplicationTile({
    super.key,
    required this.state,
    required this.application,
    this.trailing,
  });

  final AppState state;
  final Application application;

  /// Shown on the right; defaults to the application status.
  final String? trailing;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(application.university),
        subtitle: Text(application.programme),
        trailing: Text(trailing ?? application.status.label),
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) =>
                DetailsScreen(state: state, applicationId: application.id!),
          ),
        ),
      ),
    );
  }
}
