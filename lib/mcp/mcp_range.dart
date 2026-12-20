import 'mcp_guard.dart';
import 'mcp_protocol.dart';

/// An inclusive calendar-day range requested by a tool call.
class McpRange {
  final DateTime start;
  final DateTime end;

  /// True when the request reached further back than the allowed history and
  /// was shortened. Tools report this so the model can tell the user.
  final bool clamped;

  const McpRange(this.start, this.end, {this.clamped = false});

  /// Calendar days covered. Computed in UTC so a daylight-saving change inside
  /// the range cannot make one of the days 23 or 25 hours long.
  int get days =>
      DateTime.utc(end.year, end.month, end.day)
          .difference(DateTime.utc(start.year, start.month, start.day))
          .inDays +
      1;

  /// The range of equal length that ends the day before [start].
  McpRange get previous {
    final prevEnd = DateTime(start.year, start.month, start.day - 1);
    final prevStart = DateTime(prevEnd.year, prevEnd.month, prevEnd.day - (days - 1));
    return McpRange(prevStart, prevEnd);
  }

  static String dateKey(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  Json toJson() => {
        'from': dateKey(start),
        'to': dateKey(end),
        'days': days,
        if (clamped) 'clampedToAllowedHistory': true,
      };
}

const List<String> kRangeNames = [
  'today',
  'yesterday',
  'last_7_days',
  'last_30_days',
  'this_week',
  'last_week',
  'this_month',
  'last_month',
];

/// Resolves the `range` (named) or `from`/`to` (ISO dates) arguments against
/// the app's logical [today] and the allowed history of [maxDays].
///
/// All arithmetic goes through the `DateTime(y, m, d ± n)` constructor rather
/// than adding `Duration`s, so daylight-saving changes never shift a day.
McpRange parseRange(Json args, {required DateTime today, required int maxDays}) {
  today = DateTime(today.year, today.month, today.day);
  DateTime day(int offset) => DateTime(today.year, today.month, today.day + offset);

  DateTime start;
  DateTime end;

  final from = args['from'];
  final to = args['to'];
  final name = args['range'];

  if (from != null || to != null) {
    if (from is! String || to is! String) {
      throw const McpToolException(
          'Give both "from" and "to" as YYYY-MM-DD dates, or use "range".');
    }
    start = _parseDate(from, 'from');
    end = _parseDate(to, 'to');
    if (end.isBefore(start)) {
      throw const McpToolException('"to" must not be before "from".');
    }
  } else {
    if (name != null && name is! String) {
      throw McpToolException('"range" must be one of: ${kRangeNames.join(', ')}.');
    }
    switch (name ?? 'last_7_days') {
      case 'today':
        start = end = today;
      case 'yesterday':
        start = end = day(-1);
      case 'last_7_days':
        start = day(-6);
        end = today;
      case 'last_30_days':
        start = day(-29);
        end = today;
      case 'this_week':
        start = day(-(today.weekday - 1));
        end = today;
      case 'last_week':
        final thisMonday = day(-(today.weekday - 1));
        start = DateTime(thisMonday.year, thisMonday.month, thisMonday.day - 7);
        end = DateTime(thisMonday.year, thisMonday.month, thisMonday.day - 1);
      case 'this_month':
        start = DateTime(today.year, today.month, 1);
        end = today;
      case 'last_month':
        start = DateTime(today.year, today.month - 1, 1);
        end = DateTime(today.year, today.month, 0);
      default:
        throw McpToolException(
            'Unknown range "${sanitizeUntrustedText(name as String, maxLength: 30)}". Use one of: ${kRangeNames.join(', ')}, or from/to dates.');
    }
  }

  if (end.isAfter(today)) end = today;
  if (start.isAfter(end)) {
    throw const McpToolException('That range is in the future.');
  }

  final earliest = day(-(maxDays - 1));
  var clamped = false;
  if (start.isBefore(earliest)) {
    start = earliest;
    clamped = true;
  }
  if (end.isBefore(start)) {
    throw McpToolException(
        'Only the last $maxDays days are available to assistants, and that range is older.');
  }
  return McpRange(start, end, clamped: clamped);
}

DateTime _parseDate(String s, String label) {
  final m = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$').firstMatch(s.trim());
  if (m == null) {
    throw McpToolException('"$label" must be a YYYY-MM-DD date.');
  }
  final y = int.parse(m.group(1)!);
  final mo = int.parse(m.group(2)!);
  final d = int.parse(m.group(3)!);
  final parsed = DateTime(y, mo, d);
  if (parsed.year != y || parsed.month != mo || parsed.day != d) {
    throw McpToolException('"$label" is not a real calendar date.');
  }
  return parsed;
}
