import 'package:flutter/services.dart';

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

/// Full date: DateTime(2025, 5, 25) -> "25 May 2025".
String formatDate(DateTime d) =>
    '${d.day} ${_monthsShort[d.month - 1]} ${d.year}';

/// A date range as "12 May – 14 May".
String formatDateRange(DateTime start, DateTime end) =>
    '${formatDayMonth(start)} – ${formatDayMonth(end)}';

/// Price band as rupee symbols: 3 -> "₹₹₹".
String priceTierSymbols(int tier) => '₹' * tier;

/// Keeps a numeric text field grouped with thousands separators while typing
/// (e.g. "2765" -> "2,765").
class ThousandsSeparatorInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final String digits = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.isEmpty) {
      return const TextEditingValue();
    }
    final String formatted = groupThousands(int.parse(digits));
    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}
