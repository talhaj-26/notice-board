import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

/// Formats a count with the digits of the active locale, so Bangla shows
/// "৭" instead of "7".
String formatCount(BuildContext context, int value) {
  final locale = Localizations.localeOf(context).languageCode;
  return NumberFormat.decimalPattern(locale).format(value);
}
