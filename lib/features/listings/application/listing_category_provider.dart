import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/listing.dart';

/// The currently-selected catalog category (Stays vs Party Venues). Shared by
/// the home toggle, search and results so the whole browse flow stays in sync.
final listingCategoryProvider =
    StateProvider<ListingCategory>((ref) => ListingCategory.stay);
