import 'package:material_ui/material_ui.dart';

import '../models/application.dart';

const _universityColors = [
  Color(0xFF4F55AD), // indigo
  Color(0xFFC4893A), // amber
  Color(0xFF438C67), // green
  Color(0xFFC25757), // red
  Color(0xFF2F85A8), // blue
  Color(0xFF8A56AC), // purple
  Color(0xFFB8508A), // pink
  Color(0xFF6B7F2A), // olive
];

/// The same for an application for as long as it exists. Colors repeat after
/// the eighth one.
Color universityColor(Application application) =>
    _universityColors[((application.id ?? 1) - 1) % _universityColors.length];

Color statusColor(ApplicationStatus status) => switch (status) {
      ApplicationStatus.wishlist => const Color(0xFF8D96AB),
      ApplicationStatus.preparing => const Color(0xFFD9982F),
      ApplicationStatus.applied => const Color(0xFF6566BE),
      ApplicationStatus.accepted => const Color(0xFF3F9068),
      ApplicationStatus.rejected => const Color(0xFFD05C5C),
    };
