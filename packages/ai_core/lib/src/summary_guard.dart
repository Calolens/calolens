/// Whether [summary] uses only numbers that appear in [facts].
///
/// The model may explain confirmed numbers but never change them, so a
/// summary that fails this check is thrown away.
bool summaryKeepsNumbers(String summary, String facts) {
  final allowed = _numbers(facts);
  return _numbers(
    summary,
  ).every((n) => allowed.any((a) => (a - n).abs() < 0.051) || _isSmallCount(n));
}

/// "Two or three", "1 meal": small whole numbers are ordinary words.
bool _isSmallCount(double n) => n <= 3 && n == n.roundToDouble();

Set<double> _numbers(String s) => {
  for (final m in RegExp(r'\d+(?:[.,]\d+)*').allMatches(_ascii(s)))
    ?_parse(m[0]!),
};

double? _parse(String s) {
  // "1,850" and "1,00,000" use commas for grouping.
  return double.tryParse(s.replaceAll(',', ''));
}

/// Turns digits of Indian scripts into Western ones. Each script's block is
/// 0x80 wide, with its ten digits at offset 0x66.
String _ascii(String s) => String.fromCharCodes([
  for (final r in s.runes)
    if (r >= 0x0966 && r <= 0x0D6F && (r & 0x7F) >= 0x66 && (r & 0x7F) <= 0x6F)
      0x30 + (r & 0x7F) - 0x66
    else
      r,
]);

/// First code point of each script's Unicode block. Each block is 0x80 wide.
const _scripts = {
  'Hindi': 0x0900,
  'Marathi': 0x0900,
  'Bengali': 0x0980,
  'Punjabi': 0x0A00,
  'Gujarati': 0x0A80,
  'Odia': 0x0B00,
  'Tamil': 0x0B80,
  'Telugu': 0x0C00,
  'Kannada': 0x0C80,
  'Malayalam': 0x0D00,
};

/// Whether [summary] is mostly in the script of [language]. Models sometimes
/// answer in English instead.
bool summaryIsInLanguage(String summary, String language) {
  final start = _scripts[language];
  if (start == null) return true;
  final native = summary.runes
      .where((r) => r >= start && r < start + 0x80)
      .length;
  final latin = RegExp('[A-Za-z]').allMatches(summary).length;
  return native > latin;
}
