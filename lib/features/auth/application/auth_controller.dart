import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_durations.dart';

/// Drives the phone + OTP auth flow. Currently **mocked** — it fakes network
/// latency and accepts any correctly-sized OTP.
///
/// Backend plug points (to be wired once `roomie-be` exists):
///   1. [sendOtp]   → Firebase Phone Auth `verifyPhoneNumber()` (free OTP delivery).
///   2. [verifyOtp] → confirm the code with Firebase, then exchange the Firebase
///                    ID token with our backend for our own access/refresh JWT.
///
/// The exposed state is an [AsyncValue] so screens can show loading/error
/// without tracking their own flags.
class AuthController extends StateNotifier<AsyncValue<void>> {
  AuthController() : super(const AsyncData<void>(null));

  Future<void> sendOtp(String phoneNumber) async {
    state = const AsyncLoading<void>();
    // TODO(backend): trigger Firebase Phone Auth for [phoneNumber].
    await Future<void>.delayed(const Duration(milliseconds: 900));
    state = const AsyncData<void>(null);
  }

  /// Returns true when the code is accepted. Mock: any 6-digit code passes.
  Future<bool> verifyOtp(String code) async {
    state = const AsyncLoading<void>();
    // TODO(backend): verify with Firebase, then mint our JWT via roomie-be.
    await Future<void>.delayed(const Duration(milliseconds: 900));
    state = const AsyncData<void>(null);
    return code.length == AppDurations.otpLength;
  }
}

final authControllerProvider =
    StateNotifierProvider<AuthController, AsyncValue<void>>(
  (ref) => AuthController(),
);
