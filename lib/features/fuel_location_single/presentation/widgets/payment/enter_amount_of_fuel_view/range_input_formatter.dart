import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

class RangeClampInputFormatter extends TextInputFormatter {
  final int min;
  final int max;

  RangeClampInputFormatter({required this.min, required this.max}) : assert(min <= max, 'min must be <= max');

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = newValue.text;

    // Allow empty input (optional)
    if (text.isEmpty) return newValue;

    final intValue = int.tryParse(text);
    if (intValue == null) {
      return oldValue; // Reject non-numeric
    }

    final clampedValue = intValue.clamp(min, max);

    // Convert clamped int back to string
    final newText = clampedValue.toString();

    return TextEditingValue(
      text: newText,
      selection: TextSelection.collapsed(offset: newText.length),
    );
  }
}

class RangeNumberInputFormatter extends TextInputFormatter {
  final double min;
  final double max;
  final NumberFormat numberFormat;

  RangeNumberInputFormatter({
    required this.min,
    required this.max,
  }) : numberFormat = NumberFormat('#,##0.##', 'en_US');

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    final newTextRaw = newValue.text.replaceAll(' ', '').replaceAll(',', '');

    // Reject multiple dots or invalid characters
    if ('.'.allMatches(newTextRaw).length > 1 || !RegExp(r'^\d*\.?\d*$').hasMatch(newTextRaw)) {
      return oldValue;
    }

    double? parsedValue = double.tryParse(newTextRaw);
    if (parsedValue == null) {
      return newValue.copyWith(text: '', selection: const TextSelection.collapsed(offset: 0));
    }

    if (parsedValue > max) parsedValue = max;
    if (parsedValue < min) parsedValue = min;

    String formatted = numberFormat.format(parsedValue).replaceAll(',', ' ');

    // Format value with space separators
    int offsetFromEnd = newValue.text.length - newValue.selection.end;
    int newOffset = formatted.length - offsetFromEnd;
    newOffset = newOffset.clamp(0, formatted.length);

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: newOffset),
    );
  }
}
