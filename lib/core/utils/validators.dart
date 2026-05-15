class Validators {
  static String? requiredField(String? value, String field) {
    if (value == null || value.trim().isEmpty) {
      return '$field is required';
    }
    return null;
  }

  static String? email(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Email is required';
    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(text)) {
      return 'Enter a valid email';
    }
    return null;
  }

  static String? minLength(String? value, int length, String field) {
    if ((value ?? '').length < length) {
      return '$field must be at least $length characters';
    }
    return null;
  }
}
