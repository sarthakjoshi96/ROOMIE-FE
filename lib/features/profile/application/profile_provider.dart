import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Whether the current user has created a host profile. The backend will drive
/// this; it stays `false` for now, so the CTA reads "Become a host" and the
/// role shows "Guest". Once a host profile exists it flips to `true`
/// ("Switch to host" / "Host").
final isHostProvider = StateProvider<bool>((ref) => false);
