import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/create_profile_screen.dart';
import '../../features/auth/presentation/otp_verification_screen.dart';
import '../../features/auth/presentation/phone_input_screen.dart';
import '../../features/host/presentation/host_onboarding_screen.dart';
import '../../features/listings/models/listing.dart';
import '../../features/listings/presentation/property_details_screen.dart';
import '../../features/listings/presentation/search_results_screen.dart';
import '../../features/onboarding/presentation/intro_screen.dart';
import '../../features/onboarding/presentation/safety_screen.dart';
import '../../features/onboarding/presentation/splash_screen.dart';
import '../../features/onboarding/presentation/welcome_screen.dart';
import '../../features/shell/presentation/main_shell_screen.dart';
import 'app_routes.dart';

/// The app router. Exposed as a provider so future auth-state redirects can
/// read other providers (e.g. a session/token provider) without refactoring.
final goRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.splash,
    routes: <RouteBase>[
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.intro,
        builder: (context, state) => const IntroScreen(),
      ),
      GoRoute(
        path: AppRoutes.welcome,
        builder: (context, state) => const WelcomeScreen(),
      ),
      GoRoute(
        path: AppRoutes.phone,
        builder: (context, state) => const PhoneInputScreen(),
      ),
      GoRoute(
        path: AppRoutes.otp,
        builder: (context, state) => OtpVerificationScreen(
          phoneNumber: state.extra as String? ?? '',
        ),
      ),
      GoRoute(
        path: AppRoutes.profile,
        builder: (context, state) => const CreateProfileScreen(),
      ),
      GoRoute(
        path: AppRoutes.safety,
        builder: (context, state) => const SafetyScreen(),
      ),
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => const MainShellScreen(),
      ),
      GoRoute(
        path: AppRoutes.results,
        builder: (context, state) =>
            SearchResultsScreen(headerLabel: state.extra as String?),
      ),
      GoRoute(
        path: AppRoutes.property,
        builder: (context, state) =>
            PropertyDetailsScreen(listing: state.extra as Listing),
      ),
      GoRoute(
        path: AppRoutes.host,
        builder: (context, state) => const HostOnboardingScreen(),
      ),
    ],
  );
});
