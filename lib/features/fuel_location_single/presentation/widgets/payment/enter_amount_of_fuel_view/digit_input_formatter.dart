import 'package:flutter/services.dart';

class DigitSpaceInputFormatter extends TextInputFormatter {
  final int groupSize;

  DigitSpaceInputFormatter({this.groupSize = 3});

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    String newText = newValue.text;

    String rawText = newText
      ..replaceAll(' ', '')
      ..replaceAll(",", ("."));

    final parts = rawText.split('.');
    if (parts.length > 2 || !RegExp(r'^\d*\.?\d*$').hasMatch(rawText)) {
      return oldValue;
    }

    String integerPart = parts[0];
    String decimalPart = parts.length == 2 ? parts[1] : '';
    decimalPart = decimalPart.endsWith('0') ? decimalPart.replaceAll("0", "") : decimalPart;

    String formattedInteger = '';
    for (int i = 0; i < integerPart.length; i++) {
      if (i != 0 && (integerPart.length - i) % groupSize == 0) {
        formattedInteger += ' ';
      }
      formattedInteger += integerPart[i];
    }

    String formatted = decimalPart.isNotEmpty ? '$formattedInteger.$decimalPart' : formattedInteger;

    int offset = formatted.length - (newText.length - newValue.selection.end);

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: offset.clamp(0, formatted.length)),
    );
  }
}
