import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/destination.dart';
import '../models/listing.dart';
import 'mock_listings.dart';

/// Source of catalog data. Currently backed by in-memory mock data; swap the
/// body of these methods for API calls once `roomie-be` exists — the rest of
/// the app depends only on this interface.
class ListingRepository {
  const ListingRepository();

  List<Destination> popularDestinations() => kMockDestinations;

  List<String> partyCategories() => kPartyCategories;

  List<Listing> recommended() => kMockListings;

  /// Other listings in the same category as [listing], excluding itself.
  List<Listing> similarTo(Listing listing) => kMockListings
      .where((Listing l) =>
          l.category == listing.category && l.id != listing.id)
      .toList(growable: false);

  /// Results for a search. Filters by category; query/location wiring comes
  /// with the real backend.
  List<Listing> search({ListingCategory? category}) {
    if (category == null) return kMockListings;
    return kMockListings
        .where((Listing l) => l.category == category)
        .toList(growable: false);
  }

  /// Saved/shortlisted listings. Local mock for now; backed by the user's
  /// wishlist once the backend exists.
  List<Listing> saved() => kMockListings.take(3).toList(growable: false);

  Listing? byId(String id) {
    for (final Listing l in kMockListings) {
      if (l.id == id) return l;
    }
    return null;
  }
}

final listingRepositoryProvider =
    Provider<ListingRepository>((ref) => const ListingRepository());
