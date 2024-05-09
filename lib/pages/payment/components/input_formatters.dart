import 'package:services_app/utils/resources.dart';

class CardDateInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    var text = newValue.text;

    if (newValue.selection.baseOffset == 0) {
      return newValue;
    }

    var buffer = StringBuffer();

    // Ensure only numbers are kept
    for (var i = 0; i < text.length; i++) {
      if (text[i].contains(RegExp(r'[0-9]'))) {
        buffer.write(text[i]);
      }
    }

    var formattedDate = buffer.toString();

    if (formattedDate.length >= 3) {
      // Add a slash after the second character if it's not already there
      if (formattedDate[2] != '/') {
        formattedDate =
            '${formattedDate.substring(0, 2)}/${formattedDate.substring(2, formattedDate.length)}';
      }
    }

    return TextEditingValue(
      text: formattedDate,
      selection: TextSelection.collapsed(offset: formattedDate.length),
    );
  }
}

class CardNumberInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    var text = newValue.text;

    var buffer = StringBuffer();

    // Remove any non-digit characters
    for (var i = 0; i < text.length; i++) {
      if (text[i].contains(RegExp(r'[0-9]'))) {
        buffer.write(text[i]);
      }
    }

    var formattedText = buffer.toString();

    // Insert spaces every 4 characters
    if (formattedText.length > 4) {
      formattedText =
          '${formattedText.substring(0, 4)} ${formattedText.substring(4)}';
    }
    if (formattedText.length > 9) {
      formattedText =
          '${formattedText.substring(0, 9)} ${formattedText.substring(9)}';
    }
    if (formattedText.length > 14) {
      formattedText =
          '${formattedText.substring(0, 14)} ${formattedText.substring(14)}';
    }

    return TextEditingValue(
      text: formattedText,
      selection: TextSelection.collapsed(offset: formattedText.length),
    );
  }
}

class UppercaseInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    return TextEditingValue(
      text: newValue.text.toUpperCase(),
      selection: newValue.selection,
    );
  }
}
