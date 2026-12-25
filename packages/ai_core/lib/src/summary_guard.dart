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
