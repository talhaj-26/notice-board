import 'package:material_ui/material_ui.dart';

/// The palette from the assessment brief, in one place.
abstract final class AppColors {
  static const Color teal = Color(0xFF0891B2);
  static const Color mist = Color(0xFFE6F6FA);
  static const Color ink = Color(0xFF0F2530);
  static const Color danger = Color(0xFFE5484D);

  /// Softer surfaces derived from the palette (dark-mode friendly).
  static const Color tealDark = Color(0xFF67E8F9);
  static const Color inkLight = Color(0xFF5B7280);
}
