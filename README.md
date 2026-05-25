# StayX — Frontend (`roomie-fe`)

Flutter app (mobile + web, single codebase) for browsing stays / halls / event
spaces and connecting with hosts. This repo currently implements the **Splash &
Intro flow** and the **Phone + OTP login flow**.

## Tech

- **Flutter** (Dart) — single codebase for Android, iOS, Web
- **Riverpod** — state management
- **go_router** — URL-based routing (deep links work on web)
- **google_fonts** (Poppins) — typography
- **shared_preferences** — local flags (e.g. onboarding seen)

## Project layout

```
lib/
  main.dart                 # entry: init prefs, ProviderScope
  app.dart                  # MaterialApp.router + theme wiring
  core/
    constants/              # 🎨 SINGLE SOURCE OF TRUTH — change theme here
      app_colors.dart       #   all colors + brand gradient
      app_strings.dart      #   all user-facing copy + brand name
      app_dimensions.dart   #   spacing / radii / sizes
      app_durations.dart    #   timings + input lengths
      app_assets.dart       #   image asset paths
    theme/                  # text styles + ThemeData built from constants
    router/                 # routes + go_router config
    providers/              # cross-cutting providers (shared_preferences)
    widgets/                # shared UI (buttons, brand wordmark, hero bg)
  features/
    onboarding/             # splash, intro, welcome
    auth/                   # phone input, OTP verification
    home/                   # placeholder landing after login
```

> **Theming:** colors, copy, spacing and timings are all centralized under
> `lib/core/constants/`. Change the palette or brand name in one place and it
> propagates app-wide.

## Brand name

The app name lives in **one constant** — `AppStrings.appName` (currently
`"StayX"`). The designs showed both "StayX" and "Vinra"; flip this one value to
rebrand. The Dart package name stays the neutral codename `roomie`.

## Getting started

Flutter isn't required to read the code, but you need it to run the app.

```bash
# 1. Install Flutter (if not already): https://docs.flutter.dev/get-started/install
#    Verify:
flutter --version

# 2. From this directory, generate the platform runners (android/ios/web).
#    This does NOT overwrite the existing lib/ — it only adds missing files.
flutter create .

# 3. Fetch packages
flutter pub get

# 4. Run
flutter run -d chrome     # web
flutter run               # connected device / emulator
```

## Backend

The Go backend (`roomie` repo) and its APIs are built after the frontend. Auth
currently uses a **mocked controller** (`features/auth/application/auth_controller.dart`)
with clearly marked plug points for: Firebase Phone Auth (free OTP delivery) →
verify token server-side → mint our own JWT.
