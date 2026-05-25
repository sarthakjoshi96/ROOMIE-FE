import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/providers/shared_preferences_provider.dart';

/// Persists whether the user has completed the intro carousel, so the splash
/// can skip straight to the welcome screen on subsequent launches.
class OnboardingRepository {
  const OnboardingRepository(this._prefs);

  final SharedPreferences _prefs;

  static const String _seenKey = 'onboarding_seen';

  bool hasSeenIntro() => _prefs.getBool(_seenKey) ?? false;

  Future<void> markIntroSeen() => _prefs.setBool(_seenKey, true);
}

final onboardingRepositoryProvider = Provider<OnboardingRepository>(
  (ref) => OnboardingRepository(ref.watch(sharedPreferencesProvider)),
);
