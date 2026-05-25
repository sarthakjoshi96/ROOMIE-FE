/// Timings and input lengths/counts. Centralized so behavior is easy to tune.
abstract final class AppDurations {
  AppDurations._();

  // ── Animation / timing ─────────────────────────────────────────────────────
  /// How long the splash stays before routing onward.
  static const Duration splash = Duration(milliseconds: 2200);
  static const Duration pageTransition = Duration(milliseconds: 300);
  static const Duration shortAnim = Duration(milliseconds: 200);

  // ── OTP ────────────────────────────────────────────────────────────────────
  static const int otpLength = 6;
  static const int otpResendSeconds = 25;

  // ── Phone ────────────────────────────────────────────────────────────────-
  static const int phoneNumberLength = 10;
}
