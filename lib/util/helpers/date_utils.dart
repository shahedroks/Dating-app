import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;

String formatToYyyyMmDd(DateTime? date) {
  if (date == null) return 'Not set';
  return DateFormat('yyyy-MM-dd').format(date);
}

/// Helper function to format raw timestamps into social-media-like relative time.
String formatTimestamp(String? rawTimestamp) {
  if (rawTimestamp == null || rawTimestamp.isEmpty) {
    return '';
  }

  try {
    // Parse the raw timestamp into a DateTime object
    final dateTime = DateTime.parse(rawTimestamp);
    // Format the DateTime using the timeago package
    return timeago.format(dateTime);
  } catch (e) {
    return '';
  }
}
