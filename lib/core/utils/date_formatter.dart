import 'package:intl/intl.dart';

/// Centralized date/time formatting so every screen renders dates
/// identically (Coding Standards: consistency across the app).
class DateFormatter {
  DateFormatter._();

  static final DateFormat _dateOnly = DateFormat('dd MMM yyyy');
  static final DateFormat _timeOnly = DateFormat('hh:mm a');
  static final DateFormat _dateTime = DateFormat('dd MMM yyyy, hh:mm a');
  static final DateFormat _dayMonth = DateFormat('dd MMM');

  static String date(DateTime dt) => _dateOnly.format(dt);
  static String time(DateTime dt) => _timeOnly.format(dt);
  static String dateTime(DateTime dt) => _dateTime.format(dt);
  static String dayMonth(DateTime dt) => _dayMonth.format(dt);

  static String relative(DateTime dt) {
    final diff = DateTime.now().difference(dt);
    if (diff.inSeconds < 60) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    return date(dt);
  }
}
