/// Number/price formatting helpers, kept dependency-free (no `intl`).

/// Groups an integer with thousands separators: 20690 -> "20,690".
String groupThousands(int value) {
  final String s = value.abs().toString();
  final StringBuffer buf = StringBuffer(value < 0 ? '-' : '');
  for (int i = 0; i < s.length; i++) {
    if (i != 0 && (s.length - i) % 3 == 0) buf.write(',');
    buf.write(s[i]);
  }
  return buf.toString();
}

/// Formats a rupee amount: 3499 -> "₹3,499".
String formatPrice(int amount) => '₹${groupThousands(amount)}';

const List<String> _monthsShort = <String>[
  'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
  'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
];

/// Day + short month: DateTime(1995, 5, 17) -> "17 May".
String formatDayMonth(DateTime d) => '${d.day} ${_monthsShort[d.month - 1]}';

/// A date range as "12 May – 14 May".
String formatDateRange(DateTime start, DateTime end) =>
    '${formatDayMonth(start)} – ${formatDayMonth(end)}';
