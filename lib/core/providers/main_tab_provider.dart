import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Index of the selected bottom-nav tab in the main shell. Exposed app-wide so
/// any screen (e.g. the home search bar) can switch tabs.
final mainTabIndexProvider = StateProvider<int>((ref) => 0);
