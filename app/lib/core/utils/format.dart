/// Formats nutrition numbers. Western digits unless the user chose Arabic ones.
class NumberStyle {
  const NumberStyle({this.arabicDigits = false});

  final bool arabicDigits;

  String call(num value, {int decimals = 0}) {
    var text = value.toStringAsFixed(decimals);
    if (decimals > 0) text = text.replaceFirst(RegExp(r'\.?0+$'), '');
    if (text == '-0') text = '0';
    if (!arabicDigits) return text;
    return String.fromCharCodes(
      text.codeUnits.map((c) => c >= 48 && c <= 57 ? c - 48 + 0x660 : c),
    );
  }

  String signed(num value) =>
      value.round() > 0 ? '+${call(value)}' : call(value);
}

/// Accepts Western and Arabic-Indic digits and the Arabic decimal separator.
double? parseNumber(String input) {
  final normalized = String.fromCharCodes(
    input.trim().codeUnits.map((c) {
      if (c >= 0x660 && c <= 0x669) return c - 0x660 + 48;
      if (c >= 0x6F0 && c <= 0x6F9) return c - 0x6F0 + 48;
      if (c == 0x66B || c == 0x2C) return 0x2E;
      return c;
    }),
  );
  final value = double.tryParse(normalized);
  return value != null && value.isFinite ? value : null;
}

/// `yyyy-MM-dd` for a local calendar day.
String isoDate(DateTime day) =>
    '${day.year.toString().padLeft(4, '0')}-'
    '${day.month.toString().padLeft(2, '0')}-'
    '${day.day.toString().padLeft(2, '0')}';

/// Lower-cases and folds Arabic letter variants for searching.
String normalizeSearch(String text) => text
    .toLowerCase()
    .replaceAll(RegExp(r'[\u064B-\u065F\u0670\u0640]'), '')
    .replaceAll(RegExp('[أإآ]'), 'ا')
    .replaceAll('ة', 'ه')
    .replaceAll('ى', 'ي')
    .trim();
