import '../../../l10n/current_l10n.dart';
import '../../../l10n/l10n.dart';

String commentTimeLabel(
  DateTime? publishedAt, {
  DateTime? now,
  AppLocalizations? l10n,
}) {
  if (publishedAt == null || publishedAt.millisecondsSinceEpoch <= 0) {
    return '';
  }
  final strings = l10n ?? CurrentL10n.value;
  final current = (now ?? DateTime.now()).toLocal();
  final date = publishedAt.toLocal();
  final elapsed = current.difference(date);
  if (!elapsed.isNegative) {
    if (elapsed.inMinutes == 0) return strings.commentTimeJustNow;
    if (elapsed.inHours == 0) {
      return strings.commentTimeMinutesAgo(elapsed.inMinutes);
    }
    if (elapsed.inDays == 0) {
      return strings.commentTimeHoursAgo(elapsed.inHours);
    }
    // Compare calendar days independently of local DST changes.
    final days = DateTime.utc(
      current.year,
      current.month,
      current.day,
    ).difference(DateTime.utc(date.year, date.month, date.day)).inDays;
    if (days == 1) {
      return strings.commentTimeYesterday(
        '${_two(date.hour)}:${_two(date.minute)}',
      );
    }
    if (days < 4) return strings.commentTimeDaysAgo(days);
  }
  final monthDay = '${_two(date.month)}-${_two(date.day)}';
  return date.year == current.year ? monthDay : '${date.year}-$monthDay';
}

String _two(int value) => value.toString().padLeft(2, '0');
