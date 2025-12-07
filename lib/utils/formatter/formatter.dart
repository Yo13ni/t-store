import 'package:intl/intl.dart';

class Tformatter {
  static String formatDate(String? dateStr) {
    if (dateStr == null || dateStr.isEmpty) return 'N/A';

    try {
      final date = DateTime.parse(dateStr);
      return DateFormat('dd-MMM-yyyy').format(date);
    } catch (e) {
      print('Error formatting date: $e');
      return dateStr;
    }
  }

  static String formatCurrency(double amount) {
    if (amount < 0.01) {
      return '\$${amount.toFixed(6)}';
    } else if (amount < 1) {
      return '\$${amount.toFixed(4)}';
    } else {
      return '\$${amount.toFixed(2)}';
    }
  }

  static String formatPhoneNumber(String phoneNumber) {
    // Assuming a 10-digit phone number for basic formatting: (XXX) XXX-XXXX
    if (phoneNumber.length == 10) {
      return '(${phoneNumber.substring(0, 3)}) ${phoneNumber.substring(3, 6)}-${phoneNumber.substring(6)}';
    } else if (phoneNumber.length == 11 && phoneNumber.startsWith('1')) {
      // Assuming 11-digit with country code 1: +1 (XXX) XXX-XXXX
      return '+1 (${phoneNumber.substring(1, 4)}) ${phoneNumber.substring(4, 7)}-${phoneNumber.substring(7)}';
    }
    // Return as is if format is not recognized
    return phoneNumber;
  }

  static String internationalFormatPhoneNumber(String phoneNumber) {
    // Remove any non-digit characters first
    var digitsOnly = phoneNumber.replaceAll(RegExp(r'\D'), '');

    // Assuming a default country code if not present, e.g., +1 for US
    if (digitsOnly.startsWith('0')) {
      // Example: Remove leading 0 for some countries if it's a local number
      digitsOnly = digitsOnly.substring(1);
    }

    if (digitsOnly.length >= 10) {
      // For simplicity, let's assume +XX XXX XXX XXXX pattern for now
      // This will need a more robust library like `libphonenumber` for real-world international formatting
      return '+${digitsOnly.substring(0, digitsOnly.length - 10)} ${digitsOnly.substring(digitsOnly.length - 10, digitsOnly.length - 7)} ${digitsOnly.substring(digitsOnly.length - 7, digitsOnly.length - 4)} ${digitsOnly.substring(digitsOnly.length - 4)}';
    }
    return phoneNumber;
  }
}

extension on double {
  String toFixed(int fractionDigits) {
    return toStringAsFixed(fractionDigits);
  }
}

extension on DateTime {
  String toLocaleString() {
    return DateFormat('dd-MMM-yyyy HH:mm:ss').format(this);
  }
}