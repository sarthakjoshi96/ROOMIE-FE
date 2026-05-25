/// All user-facing copy lives here — keeps the UI free of string literals and
/// makes rebranding / future localization a single-file change.
abstract final class AppStrings {
  AppStrings._();

  // ── Brand ────────────────────────────────────────────────────────────────
  /// The app's display name. Flip this one value to rebrand (e.g. "Vinra").
  static const String appName = 'StayX';

  /// The wordmark is rendered as [brandPrefix] + accented [brandAccent].
  /// For "StayX" → "Stay" + "X". If you change [appName], update these too.
  static const String brandPrefix = 'Stay';
  static const String brandAccent = 'X';

  // ── Welcome screen ─────────────────────────────────────────────────────────
  static const String welcomeTagline = 'Stays & Celebrations.\nAll in one place.';
  static const String getStarted = 'Get Started';
  static const String loginSignup = 'Login / Sign Up';
  static const String trustedFooter = 'Trusted by thousands of hosts and guests';

  // ── Splash screen ──────────────────────────────────────────────────────────
  static const String splashTagline = 'Stay. Celebrate. Belong.';
  static const String splashSubtitle =
      'Luxury stays & perfect celebrations in one place';
  static const String loading = 'Loading…';

  // ── Intro carousel ─────────────────────────────────────────────────────────
  static const String skip = 'Skip';
  static const String next = 'Next';

  static const String introStaysTitle = 'Find stays\nfor every trip';
  static const String introStaysSubtitle =
      'Villas, Apartments, Cabins\nWeekend getaways & more';

  static const String introCelebrationsTitle =
      'Plan celebrations\nthat create memories';
  static const String introCelebrationsSubtitle =
      'Weddings, Birthdays, Parties\n& all special moments';

  static const String introTrustedTitle =
      'Trusted by thousands\nloved for our service';
  static const List<String> introTrustedFeatures = <String>[
    'Verified properties',
    'Real photos & reviews',
    'Secure payments',
    '24/7 customer support',
  ];

  // ── Phone input ────────────────────────────────────────────────────────────
  static const String countryCode = '+91';
  static const String phoneTitle = 'Enter your\nmobile number';
  static const String phoneSubtitle = 'We will send you a verification code';
  static const String phoneHint = '98765 43210';
  static const String whatsappOptIn = 'Send me updates on WhatsApp';
  static const String continueLabel = 'Continue';
  static const String termsPrefix = 'By continuing, you agree to our ';
  static const String termsLink = 'Terms & Conditions & Privacy Policy';

  // ── OTP verification ───────────────────────────────────────────────────────
  static const String otpTitle = 'Enter OTP';
  static const String otpSubtitlePrefix = "We've sent a 6-digit code to";
  static const String otpAutoReading = 'Auto reading OTP…';
  static const String resendPrefix = 'Resend OTP in';
  static const String resend = 'Resend OTP';
  static const String changeNumber = 'Change Number';
  static const String verify = 'Verify';

  // ── Create profile ─────────────────────────────────────────────────────────
  static const String profileTitle = "Let's create your\nprofile";
  static const String profileSubtitle =
      'This helps us personalize your experience';
  static const String fullNameLabel = 'Full Name';
  static const String fullNameHint = 'Enter your full name';
  static const String dobLabel = 'Date of Birth (Optional)';
  static const String dobHint = 'Select your date of birth';
  static const String genderLabel = 'Gender (Optional)';
  static const String genderMale = 'Male';
  static const String genderFemale = 'Female';
  static const String genderOther = 'Other';
  static const String photoComingSoon = 'Photo upload coming soon';

  // ── Safety ─────────────────────────────────────────────────────────────────
  static const String safetyTitle = 'Your safety is\nour priority';
  static const List<String> safetyPoints = <String>[
    'Verified & trusted listings',
    'Secure payments',
    '24/7 customer support',
    'Your data is always protected',
  ];
  static const String exploreApp = 'Explore App';

  // ── Home (placeholder) ─────────────────────────────────────────────────────
  static const String homePlaceholderTitle = "You're in 🎉";
  static const String homePlaceholderSubtitle = 'Home & listings — coming next.';

  // ── Bottom navigation ──────────────────────────────────────────────────────
  static const String navHome = 'Home';
  static const String navSearch = 'Search';
  static const String navInbox = 'Inbox';
  static const String navWishlist = 'Wishlist';
  static const String navProfile = 'Profile';

  // ── Home (Stays) ───────────────────────────────────────────────────────────
  static const String greetingPrefix = 'Hi, ';
  static const String greetingFallbackName = 'there';
  static const String greetingSubtitle = 'Where do you want to go?';
  static const String tabStays = 'Stays (BNB)';
  static const String tabPartyVenues = 'Party Venues';
  static const String homeSearchHint = 'Search city, property or locality';
  static const String quickNearMe = 'Near me';
  static const String quickDates = 'Dates';
  static const String quickGuests = 'Guests';
  static const String quickFilters = 'Filters';
  static const String popularDestinations = 'Popular Destinations';
  static const String recommendedForYou = 'Recommended for you';
  static const String viewAll = 'View all';
  static const String staysCountSuffix = '+ stays';

  // ── Search ─────────────────────────────────────────────────────────────────
  static const String searchTitle = 'Where are you going?';
  static const String locationLabel = 'Location';
  static const String checkInOutLabel = 'Check-in – Check-out';
  static const String guestsLabel = 'Guests';
  static const String searchStays = 'Search Stays';
  static const String popularSearches = 'Popular Searches';
  static const List<String> popularSearchTerms = <String>[
    'Goa', 'Pondicherry', 'Manali', 'Udaipur',
  ];

  // ── Results (Available Properties) ───────────────────────────────────────────
  static const String resultsTitle = 'Available Properties';
  static const String filtersButton = 'Filters';
  static const String mapComingSoon = 'Map view — integration coming soon';
  static const String listView = 'List';
  static const String mapView = 'Map';
  static const String available = 'Available';
  static const String perNight = '/night';
  static const String reviewsSuffix = 'reviews';

  // ── Property details ─────────────────────────────────────────────────────────
  static const String verifiedProperty = 'Verified Property';
  static const String aboutProperty = 'About this property';
  static const String highlights = 'Highlights';
  static const String moreSuffix = 'more';
  static const String call = 'Call';
  static const String message = 'Message';
  static const String review = 'Review';

  // ── Generic ──────────────────────────────────────────────────────────────────
  static const String comingSoon = 'Coming soon';

  // ── Errors / validation ────────────────────────────────────────────────────
  static const String invalidPhone = 'Enter a valid 10-digit mobile number';
  static const String invalidOtp = 'Enter the 6-digit code';
}
