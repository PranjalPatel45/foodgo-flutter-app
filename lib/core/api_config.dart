class ApiConfig {
  ApiConfig._();

  static const baseUrl = 'https://shoply-kj50.onrender.com/api';
  static const login = '$baseUrl/auth/login';
  static const register = '$baseUrl/auth/register';

  static const timeout = Duration(seconds: 60);
}
