import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/gradient_button.dart';

/// What kind of listing the user wants to host.
enum HostType { roomStay, partyVenue }

class _HostOption {
  const _HostOption(this.icon, this.label);
  final IconData icon;
  final String label;
}

/// Airbnb-style host onboarding wizard (themed indigo). 13 steps from choosing
/// a listing type through publishing. This is a UI walkthrough — nothing is
/// persisted and it does NOT mark the user a host; that waits on the backend.
class HostOnboardingScreen extends StatefulWidget {
  const HostOnboardingScreen({super.key});

  @override
  State<HostOnboardingScreen> createState() => _HostOnboardingScreenState();
}

class _HostOnboardingScreenState extends State<HostOnboardingScreen> {
  // Steps: 0 chooser · 1 overview · 2 propertyType · 3 houseRules · 4 address ·
  // 5 basics · 6 standOut · 7 photos · 8 title · 9 description · 10 price ·
  // 11 review · 12 congrats
  static const int _lastFormStep = 11; // review (publish -> congrats)
  static const int _congrats = 12;

  int _step = 0;
  HostType? _hostType;
  String? _propertyType;
  String? _guestType;
  int _guests = 2;
  int _bedrooms = 1;
  int _beds = 1;
  int _bathrooms = 1;
  int _washrooms = 1;
  final List<Uint8List> _photos = <Uint8List>[];
  final ImagePicker _picker = ImagePicker();

  final TextEditingController _street = TextEditingController();
  final TextEditingController _area = TextEditingController();
  final TextEditingController _city = TextEditingController();
  final TextEditingController _state = TextEditingController();
  final TextEditingController _pincode = TextEditingController();
  final TextEditingController _country =
      TextEditingController(text: AppStrings.hostCountryValue);
  final TextEditingController _title = TextEditingController();
  final TextEditingController _description = TextEditingController();
  final TextEditingController _price1to3 = TextEditingController(text: '2,765');
  final TextEditingController _price7 = TextEditingController(text: '2,500');
  final TextEditingController _price30 = TextEditingController(text: '2,200');

  static const List<_HostOption> _roomTypes = <_HostOption>[
    _HostOption(Icons.home_outlined, 'House'),
    _HostOption(Icons.apartment, 'Flat / Apartment'),
    _HostOption(Icons.night_shelter, 'Guest House'),
    _HostOption(Icons.hotel_outlined, 'Hotel'),
    _HostOption(Icons.agriculture_outlined, 'Farm'),
    _HostOption(Icons.cabin, 'Tent'),
    _HostOption(Icons.airport_shuttle, 'Campervan / Motorhome'),
    _HostOption(Icons.cottage_outlined, 'Casa Particular'),
  ];

  static const List<_HostOption> _venueTypes = <_HostOption>[
    _HostOption(Icons.meeting_room_outlined, 'Banquet Hall'),
    _HostOption(Icons.grass_outlined, 'Lawn'),
    _HostOption(Icons.holiday_village_outlined, 'Farmhouse'),
    _HostOption(Icons.pool_outlined, 'Resort'),
    _HostOption(Icons.deck_outlined, 'Rooftop'),
    _HostOption(Icons.local_florist_outlined, 'Garden'),
    _HostOption(Icons.nightlife_outlined, 'Club / Lounge'),
    _HostOption(Icons.business_outlined, 'Convention Hall'),
  ];

  List<_HostOption> get _propertyOptions =>
      _hostType == HostType.partyVenue ? _venueTypes : _roomTypes;

  @override
  void dispose() {
    for (final TextEditingController c in <TextEditingController>[
      _street, _area, _city, _state, _pincode, _country, _title, _description,
      _price1to3, _price7, _price30,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  bool get _canAdvance {
    switch (_step) {
      case 0:
        return _hostType != null;
      case 2:
        return _propertyType != null;
      case 3:
        return _guestType != null;
      case 8:
        return _title.text.trim().isNotEmpty;
      case 10:
        return _priceValid;
      default:
        return true;
    }
  }

  /// Parses the digits out of a price controller; returns null when empty.
  int? _priceValue(TextEditingController c) {
    final String digits = c.text.replaceAll(RegExp(r'[^0-9]'), '');
    return digits.isEmpty ? null : int.tryParse(digits);
  }

  /// True iff all three prices are set and `1–3 days ≥ 7 days+ ≥ 30 days+`.
  bool get _priceValid {
    final int? a = _priceValue(_price1to3);
    final int? b = _priceValue(_price7);
    final int? c = _priceValue(_price30);
    if (a == null || b == null || c == null) return false;
    return a >= b && b >= c;
  }

  String? get _priceError {
    final int? a = _priceValue(_price1to3);
    final int? b = _priceValue(_price7);
    final int? c = _priceValue(_price30);
    if (a == null || b == null || c == null) {
      return AppStrings.hostPriceErrorEmpty;
    }
    if (a < b || b < c) return AppStrings.hostPriceErrorOrder;
    return null;
  }

  String get _nextLabel {
    if (_step == 1) return AppStrings.hostGetStarted;
    if (_step == _lastFormStep) return AppStrings.hostPublish;
    return AppStrings.hostNext;
  }

  void _next() => setState(() => _step++);

  void _back() => setState(() => _step = (_step - 1).clamp(0, _congrats));

  Future<void> _pickPhotos() async {
    final List<XFile> picked =
        await _picker.pickMultiImage(maxWidth: 1600, imageQuality: 80);
    if (picked.isEmpty) return;
    final List<Uint8List> bytes = <Uint8List>[];
    for (final XFile file in picked) {
      bytes.add(await file.readAsBytes());
    }
    if (!mounted) return;
    setState(() => _photos.addAll(bytes));
  }

  @override
  Widget build(BuildContext context) {
    final bool isCongrats = _step == _congrats;

    return Scaffold(
      appBar: isCongrats
          ? null
          : AppBar(
              automaticallyImplyLeading: false,
              actions: <Widget>[
                TextButton(
                  onPressed: () => context.pop(),
                  child: Text(
                    AppStrings.hostSaveExit,
                    style: AppTextStyles.titleMedium
                        .copyWith(decoration: TextDecoration.underline),
                  ),
                ),
                const SizedBox(width: AppDimensions.spaceXs),
              ],
            ),
      body: SafeArea(
        top: false,
        child: Padding(
          padding: AppDimensions.screenPadding,
          child: _buildStep(),
        ),
      ),
      bottomNavigationBar: isCongrats
          ? _CongratsBar(onDashboard: () => context.pop())
          : _BottomBar(
              progress: (_step + 1) / (_lastFormStep + 1),
              showBack: _step > 0,
              nextLabel: _nextLabel,
              onBack: _back,
              onNext: _canAdvance ? _next : null,
            ),
    );
  }

  Widget _buildStep() {
    switch (_step) {
      case 0:
        return _chooser();
      case 1:
        return _overview();
      case 2:
        return _propertyGrid();
      case 3:
        return _houseRules();
      case 4:
        return _address();
      case 5:
        return _basics();
      case 6:
        return _standOut();
      case 7:
        return _photosStep();
      case 8:
        return _titleStep();
      case 9:
        return _descriptionStep();
      case 10:
        return _price();
      case 11:
        return _review();
      default:
        return const _Congrats();
    }
  }

  // ── Steps ───────────────────────────────────────────────────────────────────

  Widget _chooser() {
    return ListView(
      children: <Widget>[
        const SizedBox(height: AppDimensions.spaceLg),
        Text(
          AppStrings.hostChooseTitle,
          textAlign: TextAlign.center,
          style: AppTextStyles.headlineMedium,
        ),
        const SizedBox(height: AppDimensions.spaceXl),
        _HostTypeCard(
          icon: Icons.villa_outlined,
          label: AppStrings.hostRoomStay,
          subtitle: AppStrings.hostRoomStaySubtitle,
          selected: _hostType == HostType.roomStay,
          onTap: () => setState(() => _hostType = HostType.roomStay),
        ),
        const SizedBox(height: AppDimensions.spaceMd),
        _HostTypeCard(
          icon: Icons.celebration_outlined,
          label: AppStrings.hostPartyVenue,
          subtitle: AppStrings.hostPartyVenueSubtitle,
          selected: _hostType == HostType.partyVenue,
          onTap: () => setState(() => _hostType = HostType.partyVenue),
        ),
      ],
    );
  }

  Widget _overview() {
    return ListView(
      children: <Widget>[
        const SizedBox(height: AppDimensions.spaceLg),
        Text(AppStrings.hostTellUsTitle, style: AppTextStyles.headlineLarge),
        const SizedBox(height: AppDimensions.spaceMd),
        Text(AppStrings.hostTellUsBody, style: AppTextStyles.bodyLarge),
        const SizedBox(height: AppDimensions.spaceXl),
        const _OverviewStep(
          number: 1,
          icon: Icons.cottage_outlined,
          title: AppStrings.hostOverviewStep1Title,
          body: AppStrings.hostOverviewStep1Body,
        ),
        const Divider(height: AppDimensions.spaceXl, color: AppColors.cardBorder),
        const _OverviewStep(
          number: 2,
          icon: Icons.photo_library_outlined,
          title: AppStrings.hostOverviewStep2Title,
          body: AppStrings.hostOverviewStep2Body,
        ),
        const Divider(height: AppDimensions.spaceXl, color: AppColors.cardBorder),
        const _OverviewStep(
          number: 3,
          icon: Icons.sell_outlined,
          title: AppStrings.hostOverviewStep3Title,
          body: AppStrings.hostOverviewStep3Body,
        ),
      ],
    );
  }

  Widget _propertyGrid() {
    return ListView(
      children: <Widget>[
        const SizedBox(height: AppDimensions.spaceLg),
        Text(AppStrings.hostDescribeTitle, style: AppTextStyles.headlineMedium),
        const SizedBox(height: AppDimensions.spaceLg),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: AppDimensions.spaceMd,
          crossAxisSpacing: AppDimensions.spaceMd,
          childAspectRatio: 1.35,
          children: <Widget>[
            for (final _HostOption option in _propertyOptions)
              _GridCard(
                option: option,
                selected: _propertyType == option.label,
                onTap: () => setState(() => _propertyType = option.label),
              ),
          ],
        ),
        const SizedBox(height: AppDimensions.spaceMd),
      ],
    );
  }

  Widget _houseRules() {
    return ListView(
      children: <Widget>[
        const SizedBox(height: AppDimensions.spaceLg),
        Text(AppStrings.hostHouseRulesTitle,
            style: AppTextStyles.headlineMedium),
        const SizedBox(height: AppDimensions.spaceXl),
        _RadioCard(
          title: AppStrings.hostEntirePlace,
          subtitle: AppStrings.hostEntirePlaceSub,
          selected: _guestType == AppStrings.hostEntirePlace,
          onTap: () => setState(() => _guestType = AppStrings.hostEntirePlace),
        ),
        const SizedBox(height: AppDimensions.spaceMd),
        _RadioCard(
          title: AppStrings.hostRoom,
          subtitle: AppStrings.hostRoomSub,
          selected: _guestType == AppStrings.hostRoom,
          onTap: () => setState(() => _guestType = AppStrings.hostRoom),
        ),
        const SizedBox(height: AppDimensions.spaceMd),
        _RadioCard(
          title: AppStrings.hostShared,
          subtitle: AppStrings.hostSharedSub,
          selected: _guestType == AppStrings.hostShared,
          onTap: () => setState(() => _guestType = AppStrings.hostShared),
        ),
      ],
    );
  }

  Widget _address() {
    return ListView(
      children: <Widget>[
        const SizedBox(height: AppDimensions.spaceLg),
        Text(AppStrings.hostAddressTitle, style: AppTextStyles.headlineMedium),
        const SizedBox(height: AppDimensions.spaceXs),
        Text(AppStrings.hostAddressSubtitle, style: AppTextStyles.bodyMedium),
        const SizedBox(height: AppDimensions.spaceLg),
        _LabeledField(
          label: AppStrings.hostStreet,
          hint: AppStrings.hostStreetHint,
          controller: _street,
        ),
        const SizedBox(height: AppDimensions.spaceMd),
        _LabeledField(
          label: AppStrings.hostArea,
          hint: AppStrings.hostAreaHint,
          controller: _area,
        ),
        const SizedBox(height: AppDimensions.spaceMd),
        _LabeledField(
          label: AppStrings.hostCity,
          hint: AppStrings.hostCityHint,
          controller: _city,
          suffixIcon: const Icon(Icons.keyboard_arrow_down_rounded),
        ),
        const SizedBox(height: AppDimensions.spaceMd),
        _LabeledField(
          label: AppStrings.hostState,
          hint: AppStrings.hostStateHint,
          controller: _state,
          suffixIcon: const Icon(Icons.keyboard_arrow_down_rounded),
        ),
        const SizedBox(height: AppDimensions.spaceMd),
        _LabeledField(
          label: AppStrings.hostPincode,
          hint: AppStrings.hostPincodeHint,
          controller: _pincode,
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: AppDimensions.spaceMd),
        _LabeledField(
          label: AppStrings.hostCountry,
          hint: AppStrings.hostCountryValue,
          controller: _country,
          readOnly: true,
          suffixIcon: const Icon(Icons.keyboard_arrow_down_rounded),
        ),
        const SizedBox(height: AppDimensions.spaceMd),
        Text(AppStrings.hostMapHint, style: AppTextStyles.bodySmall),
        const SizedBox(height: AppDimensions.spaceXs),
        const _MapPlaceholder(),
        const SizedBox(height: AppDimensions.spaceMd),
      ],
    );
  }

  Widget _basics() {
    return ListView(
      children: <Widget>[
        const SizedBox(height: AppDimensions.spaceLg),
        Text(AppStrings.hostBasicsTitle, style: AppTextStyles.headlineMedium),
        const SizedBox(height: AppDimensions.spaceXs),
        Text(AppStrings.hostBasicsSubtitle, style: AppTextStyles.bodyMedium),
        const SizedBox(height: AppDimensions.spaceLg),
        _StepperRow(
          label: AppStrings.hostGuests,
          value: _guests,
          onMinus: _guests > 1 ? () => setState(() => _guests--) : null,
          onPlus: () => setState(() => _guests++),
        ),
        _StepperRow(
          label: AppStrings.hostBedrooms,
          value: _bedrooms,
          onMinus: _bedrooms > 0 ? () => setState(() => _bedrooms--) : null,
          onPlus: () => setState(() => _bedrooms++),
        ),
        _StepperRow(
          label: AppStrings.hostBeds,
          value: _beds,
          onMinus: _beds > 0 ? () => setState(() => _beds--) : null,
          onPlus: () => setState(() => _beds++),
        ),
        _StepperRow(
          label: AppStrings.hostBathrooms,
          value: _bathrooms,
          onMinus: _bathrooms > 0 ? () => setState(() => _bathrooms--) : null,
          onPlus: () => setState(() => _bathrooms++),
        ),
        _StepperRow(
          label: AppStrings.hostWashrooms,
          value: _washrooms,
          onMinus: _washrooms > 0 ? () => setState(() => _washrooms--) : null,
          onPlus: () => setState(() => _washrooms++),
        ),
      ],
    );
  }

  Widget _standOut() {
    return ListView(
      children: <Widget>[
        const SizedBox(height: AppDimensions.spaceLg),
        Text(
          AppStrings.hostStandOutLabel,
          style: AppTextStyles.titleMedium.copyWith(color: AppColors.primary),
        ),
        const SizedBox(height: AppDimensions.spaceXs),
        Text(AppStrings.hostStandOutTitle, style: AppTextStyles.headlineLarge),
        const SizedBox(height: AppDimensions.spaceMd),
        Text(AppStrings.hostStandOutBody, style: AppTextStyles.bodyLarge),
      ],
    );
  }

  Widget _photosStep() {
    return ListView(
      children: <Widget>[
        const SizedBox(height: AppDimensions.spaceLg),
        Text(AppStrings.hostPhotosTitle, style: AppTextStyles.headlineMedium),
        const SizedBox(height: AppDimensions.spaceXs),
        Text(AppStrings.hostPhotosSubtitle, style: AppTextStyles.bodyMedium),
        const SizedBox(height: AppDimensions.spaceLg),
        GridView.count(
          crossAxisCount: 3,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: AppDimensions.spaceSm,
          crossAxisSpacing: AppDimensions.spaceSm,
          children: <Widget>[
            for (int i = 0; i < _photos.length; i++)
              _PhotoTile(
                bytes: _photos[i],
                onRemove: () => setState(() => _photos.removeAt(i)),
              ),
            _AddPhotoTile(onTap: _pickPhotos),
          ],
        ),
        const SizedBox(height: AppDimensions.spaceMd),
      ],
    );
  }

  Widget _titleStep() {
    return ListView(
      children: <Widget>[
        const SizedBox(height: AppDimensions.spaceLg),
        Text(AppStrings.hostTitleTitle, style: AppTextStyles.headlineMedium),
        const SizedBox(height: AppDimensions.spaceXs),
        Text(AppStrings.hostTitleSubtitle, style: AppTextStyles.bodyMedium),
        const SizedBox(height: AppDimensions.spaceLg),
        TextField(
          controller: _title,
          maxLength: 50,
          onChanged: (_) => setState(() {}),
          decoration: const InputDecoration(hintText: AppStrings.hostTitleHint),
        ),
      ],
    );
  }

  Widget _descriptionStep() {
    return ListView(
      children: <Widget>[
        const SizedBox(height: AppDimensions.spaceLg),
        Text(AppStrings.hostDescTitle, style: AppTextStyles.headlineMedium),
        const SizedBox(height: AppDimensions.spaceXs),
        Text(AppStrings.hostDescSubtitle, style: AppTextStyles.bodyMedium),
        const SizedBox(height: AppDimensions.spaceLg),
        TextField(
          controller: _description,
          maxLength: 500,
          maxLines: 6,
          decoration: const InputDecoration(
            alignLabelWithHint: true,
          ),
        ),
      ],
    );
  }

  Widget _price() {
    final int? a = _priceValue(_price1to3);
    final int? b = _priceValue(_price7);
    final int? c = _priceValue(_price30);
    final bool invalid7 = a != null && b != null && a < b;
    final bool invalid30 = b != null && c != null && b < c;
    final String? error = _priceError;
    void rebuild(String _) => setState(() {});

    return ListView(
      children: <Widget>[
        const SizedBox(height: AppDimensions.spaceLg),
        Text(AppStrings.hostPriceTitle, style: AppTextStyles.headlineMedium),
        const SizedBox(height: AppDimensions.spaceXs),
        Text(AppStrings.hostPriceSubtitle, style: AppTextStyles.bodyMedium),
        const SizedBox(height: AppDimensions.spaceLg),
        _PriceCard(
          label: AppStrings.hostPrice1to3,
          controller: _price1to3,
          onChanged: rebuild,
        ),
        const SizedBox(height: AppDimensions.spaceMd),
        _PriceCard(
          label: AppStrings.hostPrice7,
          controller: _price7,
          invalid: invalid7,
          onChanged: rebuild,
        ),
        const SizedBox(height: AppDimensions.spaceMd),
        _PriceCard(
          label: AppStrings.hostPrice30,
          controller: _price30,
          invalid: invalid30,
          onChanged: rebuild,
        ),
        if (error != null) ...<Widget>[
          const SizedBox(height: AppDimensions.spaceMd),
          Text(
            error,
            style: AppTextStyles.bodySmall.copyWith(color: AppColors.error),
          ),
        ],
      ],
    );
  }

  Widget _review() {
    final String location = _city.text.trim().isNotEmpty
        ? _city.text.trim()
        : AppStrings.hostCountryValue;
    return ListView(
      children: <Widget>[
        const SizedBox(height: AppDimensions.spaceLg),
        Text(AppStrings.hostReviewTitle, style: AppTextStyles.headlineMedium),
        const SizedBox(height: AppDimensions.spaceXs),
        Text(AppStrings.hostReviewSubtitle, style: AppTextStyles.bodyMedium),
        const SizedBox(height: AppDimensions.spaceLg),
        _ReviewRow(
          title: AppStrings.hostReviewPhotos,
          value: '${_photos.length} photos',
        ),
        _ReviewRow(
          title: AppStrings.hostReviewTitleLabel,
          value: _title.text.trim().isEmpty
              ? AppStrings.hostReviewNotSet
              : _title.text.trim(),
        ),
        _ReviewRow(
          title: AppStrings.hostReviewDescription,
          value: _description.text.trim().isEmpty
              ? AppStrings.hostReviewNotSet
              : AppStrings.hostReviewAdded,
        ),
        _ReviewRow(title: AppStrings.hostReviewLocation, value: location),
        _ReviewRow(
          title: AppStrings.hostReviewHouseRules,
          value: _guestType ?? AppStrings.hostReviewNotSet,
        ),
        _ReviewRow(
          title: AppStrings.hostReviewPrice,
          value: '₹${_price1to3.text} per night',
        ),
        _ReviewRow(
          title: AppStrings.hostReviewDetails,
          value: '$_guests Guests · $_bedrooms Bedrooms',
        ),
      ],
    );
  }
}

// ── Shared sub-widgets ────────────────────────────────────────────────────────

class _HostTypeCard extends StatelessWidget {
  const _HostTypeCard({
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.all(AppDimensions.spaceLg),
        decoration: _selectableBox(selected),
        child: Row(
          children: <Widget>[
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(label, style: AppTextStyles.titleLarge),
                  const SizedBox(height: 2),
                  Text(subtitle, style: AppTextStyles.bodySmall),
                ],
              ),
            ),
            const SizedBox(width: AppDimensions.spaceMd),
            Icon(icon, size: AppDimensions.iconLg, color: AppColors.primary),
          ],
        ),
      ),
    );
  }
}

class _OverviewStep extends StatelessWidget {
  const _OverviewStep({
    required this.number,
    required this.icon,
    required this.title,
    required this.body,
  });

  final int number;
  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text('$number', style: AppTextStyles.titleLarge),
        const SizedBox(width: AppDimensions.spaceMd),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(title, style: AppTextStyles.titleMedium),
              const SizedBox(height: 2),
              Text(body, style: AppTextStyles.bodyMedium),
            ],
          ),
        ),
        const SizedBox(width: AppDimensions.spaceMd),
        Icon(icon, size: AppDimensions.iconLg, color: AppColors.primary),
      ],
    );
  }
}

class _GridCard extends StatelessWidget {
  const _GridCard({
    required this.option,
    required this.selected,
    required this.onTap,
  });

  final _HostOption option;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.all(AppDimensions.spaceMd),
        decoration: _selectableBox(selected),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Icon(option.icon, color: AppColors.textPrimary),
            const Spacer(),
            Text(option.label, style: AppTextStyles.titleMedium),
          ],
        ),
      ),
    );
  }
}

class _RadioCard extends StatelessWidget {
  const _RadioCard({
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.all(AppDimensions.spaceLg),
        decoration: _selectableBox(selected),
        child: Row(
          children: <Widget>[
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(title, style: AppTextStyles.titleMedium),
                  const SizedBox(height: 2),
                  Text(subtitle, style: AppTextStyles.bodySmall),
                ],
              ),
            ),
            const SizedBox(width: AppDimensions.spaceMd),
            Icon(
              selected
                  ? Icons.radio_button_checked
                  : Icons.radio_button_unchecked,
              color: selected ? AppColors.primary : AppColors.textSecondary,
            ),
          ],
        ),
      ),
    );
  }
}

class _LabeledField extends StatelessWidget {
  const _LabeledField({
    required this.label,
    required this.hint,
    required this.controller,
    this.keyboardType,
    this.readOnly = false,
    this.suffixIcon,
  });

  final String label;
  final String hint;
  final TextEditingController controller;
  final TextInputType? keyboardType;
  final bool readOnly;
  final Widget? suffixIcon;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(label, style: AppTextStyles.bodySmall),
        const SizedBox(height: AppDimensions.spaceXs),
        TextField(
          controller: controller,
          readOnly: readOnly,
          keyboardType: keyboardType,
          decoration: InputDecoration(hintText: hint, suffixIcon: suffixIcon),
        ),
      ],
    );
  }
}

class _MapPlaceholder extends StatelessWidget {
  const _MapPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 140,
      decoration: BoxDecoration(
        color: AppColors.mapBackground,
        borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
      ),
      child: const Center(
        child: Icon(Icons.location_pin, size: 40, color: AppColors.accent),
      ),
    );
  }
}

class _StepperRow extends StatelessWidget {
  const _StepperRow({
    required this.label,
    required this.value,
    required this.onMinus,
    required this.onPlus,
  });

  final String label;
  final int value;
  final VoidCallback? onMinus;
  final VoidCallback onPlus;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppDimensions.spaceXs),
      child: Row(
        children: <Widget>[
          Expanded(child: Text(label, style: AppTextStyles.bodyLarge)),
          IconButton.outlined(
            onPressed: onMinus,
            icon: const Icon(Icons.remove_rounded),
          ),
          SizedBox(
            width: 48,
            child: Text(
              '$value',
              textAlign: TextAlign.center,
              style: AppTextStyles.titleMedium,
            ),
          ),
          IconButton.outlined(
            onPressed: onPlus,
            icon: const Icon(Icons.add_rounded),
          ),
        ],
      ),
    );
  }
}

class _PhotoTile extends StatelessWidget {
  const _PhotoTile({required this.bytes, required this.onRemove});

  final Uint8List bytes;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        Positioned.fill(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
            child: Image.memory(
              bytes,
              fit: BoxFit.cover,
              gaplessPlayback: true,
            ),
          ),
        ),
        Positioned(
          top: 4,
          right: 4,
          child: GestureDetector(
            onTap: onRemove,
            behavior: HitTestBehavior.opaque,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(
                color: AppColors.background,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.close_rounded,
                  size: 14, color: AppColors.textPrimary),
            ),
          ),
        ),
      ],
    );
  }
}

class _AddPhotoTile extends StatelessWidget {
  const _AddPhotoTile({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
          border: Border.all(color: AppColors.inputBorder),
        ),
        child: const Center(
          child: Icon(Icons.add_rounded, color: AppColors.textSecondary),
        ),
      ),
    );
  }
}

class _PriceCard extends StatelessWidget {
  const _PriceCard({
    required this.label,
    required this.controller,
    this.invalid = false,
    this.onChanged,
  });

  final String label;
  final TextEditingController controller;
  final bool invalid;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.spaceLg),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
        border: Border.all(
          color: invalid ? AppColors.error : AppColors.inputBorder,
          width: invalid ? 1.5 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(label, style: AppTextStyles.bodyMedium),
          const SizedBox(height: AppDimensions.spaceXs),
          Row(
            children: <Widget>[
              Text('₹', style: AppTextStyles.headlineMedium),
              const SizedBox(width: 2),
              Expanded(
                child: TextField(
                  controller: controller,
                  keyboardType: TextInputType.number,
                  inputFormatters: <TextInputFormatter>[
                    ThousandsSeparatorInputFormatter(),
                  ],
                  onChanged: onChanged,
                  style: AppTextStyles.headlineMedium,
                  decoration: const InputDecoration(
                    isCollapsed: true,
                    filled: false,
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                  ),
                ),
              ),
              Text(' ${AppStrings.perNight}', style: AppTextStyles.bodyMedium),
              const SizedBox(width: AppDimensions.spaceSm),
              const Icon(Icons.edit_outlined,
                  size: 18, color: AppColors.textSecondary),
            ],
          ),
        ],
      ),
    );
  }
}

class _ReviewRow extends StatelessWidget {
  const _ReviewRow({required this.title, required this.value});

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppDimensions.spaceSm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Icon(Icons.check_circle_rounded,
              size: 20, color: AppColors.success),
          const SizedBox(width: AppDimensions.spaceMd),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(title, style: AppTextStyles.titleMedium),
                Text(value, style: AppTextStyles.bodySmall),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Congrats extends StatelessWidget {
  const _Congrats();

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: <Widget>[
        const SizedBox(height: AppDimensions.spaceXxl),
        const Center(child: Text('🎉', style: TextStyle(fontSize: 64))),
        const SizedBox(height: AppDimensions.spaceLg),
        Text(
          AppStrings.hostCongratsTitle,
          textAlign: TextAlign.center,
          style: AppTextStyles.headlineMedium,
        ),
        const SizedBox(height: AppDimensions.spaceXs),
        Text(
          AppStrings.hostCongratsSubtitle,
          textAlign: TextAlign.center,
          style: AppTextStyles.bodyLarge,
        ),
        const SizedBox(height: AppDimensions.spaceXl),
        const _CongratsBullet(AppStrings.hostCongratsBullet1),
        const _CongratsBullet(AppStrings.hostCongratsBullet2),
        const _CongratsBullet(AppStrings.hostCongratsBullet3),
      ],
    );
  }
}

class _CongratsBullet extends StatelessWidget {
  const _CongratsBullet(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppDimensions.spaceXs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Icon(Icons.check_circle_outline_rounded,
              size: 20, color: AppColors.primary),
          const SizedBox(width: AppDimensions.spaceSm),
          Expanded(child: Text(text, style: AppTextStyles.bodyLarge)),
        ],
      ),
    );
  }
}

class _BottomBar extends StatelessWidget {
  const _BottomBar({
    required this.progress,
    required this.showBack,
    required this.nextLabel,
    required this.onBack,
    required this.onNext,
  });

  final double progress;
  final bool showBack;
  final String nextLabel;
  final VoidCallback onBack;
  final VoidCallback? onNext;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        LinearProgressIndicator(
          value: progress,
          minHeight: 4,
          backgroundColor: AppColors.cardBorder,
          valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 10, 24, 10),
            child: Row(
              children: <Widget>[
                if (showBack)
                  TextButton(
                    onPressed: onBack,
                    child: Text(
                      AppStrings.hostBack,
                      style: AppTextStyles.titleMedium
                          .copyWith(decoration: TextDecoration.underline),
                    ),
                  ),
                const Spacer(),
                ElevatedButton(
                  onPressed: onNext,
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(0, 52),
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(AppDimensions.radiusMd),
                    ),
                  ),
                  child: Text(nextLabel),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _CongratsBar extends StatelessWidget {
  const _CongratsBar({required this.onDashboard});

  final VoidCallback onDashboard;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 10, 24, 12),
        child: GradientButton(
          label: AppStrings.hostGoToDashboard,
          onPressed: onDashboard,
        ),
      ),
    );
  }
}

/// Selectable card decoration shared by the chooser, grid and radio cards.
BoxDecoration _selectableBox(bool selected) => BoxDecoration(
      color: selected ? AppColors.primary.withOpacity(0.06) : AppColors.background,
      borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
      border: Border.all(
        color: selected ? AppColors.primary : AppColors.inputBorder,
        width: selected ? 2 : 1,
      ),
    );
