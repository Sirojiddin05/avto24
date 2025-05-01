import 'package:flutter/services.dart';

class DigitSpaceWithRangeFormatter extends TextInputFormatter {
  final int groupSize;
  final num min;
  final num max;

  DigitSpaceWithRangeFormatter({
    this.groupSize = 3,
    required this.min,
    required this.max,
  });

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    String input = newValue.text;

    // Remove formatting spaces and normalize comma to dot
    String raw = input.replaceAll(' ', '').replaceAll(',', '.');

    // Allow empty input
    if (raw.isEmpty) {
      return newValue;
    }

    // Early exit on invalid format
    final parts = raw.split('.');
    if (parts.length > 2 || !RegExp(r'^\d*\.?\d*$').hasMatch(raw)) {
      return oldValue;
    }

    num? parsed = num.tryParse(raw);
    if (parsed == null) return oldValue;

    // Clamp value between min and max
    parsed = parsed.clamp(min, max);

    // Convert back to string
    final clampedStr = parsed.toStringAsFixed(raw.contains('.') ? raw.split('.').last.length : 0);

    // Split integer/decimal again
    final split = clampedStr.split('.');
    final integerPart = split[0];
    final decimalPart = split.length == 2 ? split[1] : '';

    // Format integer part with spacing
    String formattedInt = '';
    for (int i = 0; i < integerPart.length; i++) {
      if (i != 0 && (integerPart.length - i) % groupSize == 0) {
        formattedInt += ' ';
      }
      formattedInt += integerPart[i];
    }

    // Final result
    final formatted = decimalPart.isNotEmpty ? '$formattedInt.$decimalPart' : formattedInt;

    int offset = formatted.length - (newValue.text.length - newValue.selection.end);

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: offset.clamp(0, formatted.length)),
    );
  }
}
