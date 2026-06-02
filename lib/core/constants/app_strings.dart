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
  static const String welcomeTagline =
      'Stays & Celebrations.\nAll in one place.';
  static const String getStarted = 'Get Started';
  static const String loginSignup = 'Login / Sign Up';
  static const String trustedFooter =
      'Trusted by thousands of hosts and guests';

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
  static const String homePlaceholderSubtitle =
      'Home & listings — coming next.';

  // ── Bottom navigation ──────────────────────────────────────────────────────
  static const String navHome = 'Home';
  static const String navSearch = 'Search';
  static const String navMessages = 'Messages';
  static const String navWishlist = 'Wishlist';
  static const String navProfile = 'Profile';

  // ── Home (Stays) ───────────────────────────────────────────────────────────
  static const String greetingPrefix = 'Hi, ';
  static const String greetingFallbackName = 'there';
  static const String greetingSubtitle = 'Where do you want to go?';
  static const String tabStays = 'Stays (BNB)';
  static const String tabPartyVenues = 'Party Venues';
  static const String homeSearchHint = 'Search city, property or locality';
  static const String homeSearchHintVenues = 'Search venues, city or locality';
  static const String popularCategories = 'Popular Categories';
  static const String popularVenues = 'Popular Venues';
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
  static const String locationHint = 'Enter city or locality';
  static const String checkInOutLabel = 'Check-in – Check-out';
  static const String guestsLabel = 'Guests';
  static const String searchStays = 'Search Stays';
  static const String popularSearches = 'Popular Searches';
  static const List<String> popularSearchTerms = <String>[
    'Goa',
    'Pondicherry',
    'Manali',
    'Udaipur',
  ];

  // ── Search (party venues) ────────────────────────────────────────────────────
  static const String searchTitleVenues = 'Where is your event?';
  static const String eventDateLabel = 'Event Date';
  static const String eventDateHint = 'Select event date';
  static const String eventTypeLabel = 'Event Type';
  static const String eventTypeHint = 'Select event type';
  static const String guestsExpectedLabel = 'Guests (Expected)';
  static const String guestsExpectedHint = 'Select expected guests';
  static const String searchVenues = 'Search Venues';
  static const List<String> eventTypes = <String>[
    'Wedding',
    'Birthday',
    'Corporate',
    'Social Events',
  ];
  static const List<String> guestRanges = <String>[
    '50 – 100 Guests',
    '100 – 150 Guests',
    '150 – 200 Guests',
    '200 – 300 Guests',
    '300 – 500 Guests',
    '500+ Guests',
  ];
  static const List<String> popularVenueSearchTerms = <String>[
    'Mumbai',
    'Pune',
    'Delhi',
    'Bangalore',
  ];

  // ── Results (Available Properties) ───────────────────────────────────────────
  static const String resultsTitle = 'Available Properties';
  static const String venuesAvailableSuffix = 'venues available';
  static const String staysAvailableSuffix = 'stays available';
  static const String filtersButton = 'Filters';
  static const String mapComingSoon = 'Map view — integration coming soon';
  static const String listView = 'List';
  static const String mapView = 'Map';
  static const String available = 'Available';
  static const String perNight = '/night';
  static const String reviewsSuffix = 'reviews';

  // ── Property details ─────────────────────────────────────────────────────────
  static const String verifiedProperty = 'Verified Property';
  static const String verifiedVenue = 'Verified Venue';
  static const String aboutProperty = 'About this property';
  static const String aboutVenue = 'About this venue';
  static const String highlights = 'Highlights';
  static const String similarStays = 'Similar Stays';
  static const String similarVenues = 'Similar Venues';
  static const String viewAllVenues = 'View All Venues';
  static const String moreSuffix = 'more';
  static const String call = 'Call';
  static const String message = 'Message';
  static const String review = 'Review';

  // ── Messages ─────────────────────────────────────────────────────────────────
  static const String messagesTitle = 'Messages';
  static const String filterAll = 'All';
  static const String filterFavourites = 'FAVOURITES';
  static const String filterMute = 'MUTE';
  static const String messagesEmptyTitle = "You don't have any messages";
  static const String messagesEmptySubtitle =
      'When you receive a new message,\nit will appear here.';

  // ── Saved / Wishlist ──────────────────────────────────────────────────────────
  static const String savedPropertiesTitle = 'Saved Properties';
  static const String viewSavedProperties = 'View Saved Properties';

  // ── Profile ──────────────────────────────────────────────────────────────────
  static const String profileHeading = 'Profile';
  static const String guestRole = 'Guest';
  static const String hostRole = 'Host';
  static const String profilePlaceholderName = 'Guest User';
  static const String myReviews = 'My Reviews';
  static const String myReviewsSubtitle =
      "Review the property you've searched for";
  static const String becomeHost = 'Become a host';
  static const String switchToHost = 'Switch to host';
  static const String hostSubtitle =
      "It's easy to start hosting and earn extra income.";
  static const String logOut = 'Log out';
  static const String getHelp = 'Get help';

  // ── Filters ──────────────────────────────────────────────────────────────────
  static const String filtersTitle = 'Filters';
  static const String priceRange = 'Price range';
  static const String priceRangeSubtitle = 'Trip price, includes all fees';
  static const String minimum = 'Minimum';
  static const String maximum = 'Maximum';
  static const String roomsAndBeds = 'Rooms and beds';
  static const String bedrooms = 'Bedrooms';
  static const String beds = 'Beds';
  static const String bathrooms = 'Bathrooms';
  static const String anyLabel = 'Any';
  static const String popular = 'Popular';
  static const String moreLabel = 'more';
  static const String propertyType = 'Property type';
  static const String primaryFilter = 'Primary Filter';
  static const String clearAll = 'Clear all';
  static const String showLabel = 'Show';
  static const String placesLabel = 'places';

  // ── Host onboarding ──────────────────────────────────────────────────────────
  static const String hostSaveExit = 'Save & exit';
  static const String hostQuestions = 'Questions?';
  static const String hostBack = 'Back';
  static const String hostNext = 'Next';
  static const String hostGetStarted = 'Get started';
  static const String hostFinish = 'Done';

  static const String hostChooseTitle = 'What would you like to host?';
  static const String hostRoomStay = 'Room Stay';
  static const String hostRoomStaySubtitle = 'Stays / BNB';
  static const String hostPartyVenue = 'Party Venue';
  static const String hostPartyVenueSubtitle = 'Venues / Party';

  static const String hostOverviewTitlePrefix = "It's easy to get started on ";
  static const String hostOverviewStep1Title = 'Tell us about your place';
  static const String hostOverviewStep1Body =
      'Share some basic info, like where it is and how many guests can stay.';
  static const String hostOverviewStep2Title = 'Make it stand out';
  static const String hostOverviewStep2Body =
      "Add 5 or more photos plus a title and description — we'll help you out.";
  static const String hostOverviewStep3Title = 'Finish up and publish';
  static const String hostOverviewStep3Body =
      'Choose a starting price, verify a few details, then publish your listing.';

  static const String hostStepLabel = 'Step 1';
  static const String hostTellUsTitle = 'Tell us about\nyour place';
  static const String hostTellUsBody =
      "In this step, we'll ask which type of property you have and whether "
      'guests book the entire place or a room. Then tell us the location and '
      'how many guests can stay.';

  static const String hostDescribeTitle =
      'Which of these best\ndescribes your place?';

  static const String hostPublish = 'Publish Listing';
  static const String hostGoToDashboard = 'Go to Dashboard';

  // House rules / guest type
  static const String hostHouseRulesTitle =
      'What type of place will guests have?';
  static const String hostEntirePlace = 'An entire place';
  static const String hostEntirePlaceSub =
      'Guests have the whole place to themselves';
  static const String hostRoom = 'A room';
  static const String hostRoomSub =
      'Guests have their own room in a home or a hotel';
  static const String hostShared = 'A shared room or shared space';
  static const String hostSharedSub =
      'Guests sleep in a room or common area that may be shared with others';

  // Address
  static const String hostAddressTitle = 'Confirm your address';
  static const String hostAddressSubtitle =
      'Let guests know where your place is located';
  static const String hostStreet = 'Street address';
  static const String hostStreetHint = 'House / Building / Street';
  static const String hostArea = 'Area / Locality';
  static const String hostAreaHint = 'Your area or locality';
  static const String hostCity = 'City';
  static const String hostCityHint = 'Select city';
  static const String hostState = 'State';
  static const String hostStateHint = 'Select state';
  static const String hostPincode = 'Pincode';
  static const String hostPincodeHint = 'Enter pincode';
  static const String hostCountry = 'Country';
  static const String hostCountryValue = 'India';
  static const String hostMapHint = 'Drag the map to set the exact location';

  // Basics
  static const String hostBasicsTitle = 'Share some basics about your place';
  static const String hostBasicsSubtitle =
      "You'll add more details later, now a few basics.";
  static const String hostGuests = 'Guests';
  static const String hostBedrooms = 'Bedrooms';
  static const String hostBeds = 'Beds';
  static const String hostBathrooms = 'Bathrooms';
  static const String hostWashrooms = 'Washrooms';

  // Make it stand out
  static const String hostStandOutLabel = 'Step 2';
  static const String hostStandOutTitle = 'Make your place\nstand out';
  static const String hostStandOutBody =
      "In this step, you'll add some of the amenities your place offers, plus "
      "5 or more photos. Then you'll create a title and description.";

  // Photos
  static const String hostPhotosTitle = 'Tell us about this look?';
  static const String hostPhotosSubtitle = 'Add at least 5 photos';

  // Title
  static const String hostTitleTitle = "Now, let's give your\nplace a title";
  static const String hostTitleSubtitle =
      'Short titles work best. You can change it later anytime.';
  static const String hostTitleHint = 'Ex: Ocean View Villa';

  // Description
  static const String hostDescTitle = 'Create your description';
  static const String hostDescSubtitle =
      'What makes your place special? Share more about your place, what it '
      'offers and what guests can expect.';

  // Price
  static const String hostPriceTitle = 'Now, set your prices';
  static const String hostPriceSubtitle =
      "We've suggested some based on similar listings.";
  static const String hostPrice1to3 = 'For 1–7 days';
  static const String hostPrice7 = 'For 7 days+';
  static const String hostPrice30 = 'For 30 days+';
  static const String hostPriceErrorEmpty =
      'Please set a price for each duration.';
  static const String hostPriceErrorOrder =
      'Longer stays must cost the same or less per day: '
      '1–3 days ≥ 7 days+ ≥ 30 days+.';

  // Review
  static const String hostReviewTitle = 'Review your listing';
  static const String hostReviewSubtitle =
      'Almost done! Please review your listing before publishing.';
  static const String hostReviewPhotos = 'Photos';
  static const String hostReviewTitleLabel = 'Title';
  static const String hostReviewDescription = 'Description';
  static const String hostReviewLocation = 'Location';
  static const String hostReviewHouseRules = 'House Rules';
  static const String hostReviewPrice = 'Price';
  static const String hostReviewDetails = 'Details';
  static const String hostReviewAdded = 'Added';
  static const String hostReviewNotSet = 'Not set';

  // Congratulations
  static const String hostCongratsTitle = 'Congratulations! 🎉';
  static const String hostCongratsSubtitle = 'Your listing is live now.';
  static const String hostCongratsBullet1 =
      'You will start receiving leads & inquiries soon.';
  static const String hostCongratsBullet2 =
      'Respond to leads quickly to increase your chances.';
  static const String hostCongratsBullet3 =
      'You can manage everything from your dashboard.';

  // ── Generic ──────────────────────────────────────────────────────────────────
  static const String comingSoon = 'Coming soon';

  // ── Errors / validation ────────────────────────────────────────────────────
  static const String invalidPhone = 'Enter a valid 10-digit mobile number';
  static const String invalidOtp = 'Enter the 6-digit code';
}
