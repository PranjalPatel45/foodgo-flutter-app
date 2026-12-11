class Validators {
  Validators._();

  static final _email = RegExp(r'^[\w.+-]+@[\w-]+(\.[\w-]+)+$');
  static final _mobile = RegExp(r'^[6-9]\d{9}$');

  static String? email(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Please enter your email';
    if (!_email.hasMatch(v)) return 'Please enter a valid email';
    return null;
  }

  static String? mobile(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Please enter your mobile number';
    if (!_mobile.hasMatch(v)) return 'Enter a valid 10-digit mobile number';
    return null;
  }

  static String? emailOrMobile(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Please enter your email or mobile number';
    if (RegExp(r'^\d+$').hasMatch(v)) return mobile(v);
    return email(v);
  }

  static String? password(String? value) {
    final v = value ?? '';
    if (v.isEmpty) return 'Please enter your password';
    if (v.length < 6) return 'Password must be at least 6 characters';
    return null;
  }

  static String? Function(String?) confirmPassword(String Function() original) {
    return (value) {
      if ((value ?? '').isEmpty) return 'Please confirm your password';
      if (value != original()) return 'Passwords do not match';
      return null;
    };
  }

  static String? gender(String? value) =>
      value == null ? 'Please select your gender' : null;

  static String? name(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Please enter your name';
    if (v.length < 2) return 'Name is too short';
    return null;
  }
}
