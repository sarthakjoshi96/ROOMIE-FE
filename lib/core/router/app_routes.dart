/// Route paths used across the app. Reference these constants instead of
/// hard-coding path strings at call sites.
abstract final class AppRoutes {
  AppRoutes._();

  static const String splash = '/';
  static const String intro = '/intro';
  static const String welcome = '/welcome';
  static const String phone = '/auth/phone';
  static const String otp = '/auth/otp';
  static const String profile = '/auth/profile';
  static const String safety = '/safety';
  static const String home = '/home';
  static const String results = '/results';
  static const String property = '/property';
  static const String host = '/host';
}
