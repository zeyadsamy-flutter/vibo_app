abstract class ApiEndpoints {
  ApiEndpoints._();

  static const String baseUrl = 'https://ecommerce.routemisr.com/';
  static const String _v1 = 'api/v1';

  // Auth
  static const String signup = '$_v1/auth/signup';
  static const String signin = '$_v1/auth/signin';
  static const String verifyToken = '$_v1/auth/verifyToken';
  static const String forgotPasswords = '$_v1/auth/forgotPasswords';
  static const String verifyResetCode = '$_v1/auth/verifyResetCode';
  static const String resetPassword = '$_v1/auth/resetPassword';

  // User
  static const String changeMyPassword = '$_v1/users/changeMyPassword';
  static const String updateMe = '$_v1/users/updateMe';
}