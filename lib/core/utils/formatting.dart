import 'package:intl/intl.dart';

String formatInstant(DateTime? utc) {
  if (utc == null) return '-';
  return DateFormat('dd/MM/yyyy HH:mm').format(utc.toLocal());
}

String formatHm(DateTime? utc) {
  if (utc == null) return '-';
  return DateFormat('HH:mm').format(utc.toLocal());
}

String formatCivilDate(String? date) =>
    (date == null || date.isEmpty) ? '-' : date;

String formatDistanceMeters(int? meters) {
  if (meters == null) return '-';
  return '${(meters / 1000).toStringAsFixed(1)} km';
}

String formatDurationSeconds(int? seconds) {
  if (seconds == null) return '-';
  final hours = seconds ~/ 3600;
  final minutes = (seconds % 3600) ~/ 60;
  return hours > 0
      ? '${hours}h${minutes.toString().padLeft(2, '0')}'
      : '$minutes min';
}
