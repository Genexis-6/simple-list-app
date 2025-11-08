class KFormValidators {
  static String? validatePhone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Phone number is required';
    }

    String digitsOnly = value.replaceAll(RegExp(r'\D'), '');

    if (digitsOnly.length < 10 || digitsOnly.length > 11) {
      return 'Phone number must be 10-11 digits';
    }

    if (!RegExp(r'^\+?\d{10,11}$').hasMatch(digitsOnly)) {
      return 'Enter a valid phone number';
    }

    return null;
  }

  static String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Username is required';
    }
    return null;
  }
}
