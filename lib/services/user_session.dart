class UserSession {
  UserSession._();

  static String? name;
  static String? email;
  static String? mobile;

  static bool get isLoggedIn => name != null || email != null;

  static void saveFromLogin(Map<String, dynamic> data) {
    final user = data['user'];
    if (user is! Map) return;
    name = _text(user['name']);
    email = _text(user['email']);
    mobile = _text(user['mobile']);
  }

  static void clear() {
    name = null;
    email = null;
    mobile = null;
  }

  static String? _text(Object? value) =>
      value is String && value.trim().isNotEmpty ? value.trim() : null;
}
