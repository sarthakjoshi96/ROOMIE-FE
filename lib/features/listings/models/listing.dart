import 'package:flutter/material.dart';

/// Whether a listing is a regular stay or a party/event venue.
enum ListingCategory { stay, party }

/// A single amenity/feature with an icon (e.g. Wi-Fi, Pool, 2 Bedrooms).
@immutable
class Amenity {
  const Amenity(this.icon, this.label);

  final IconData icon;
  final String label;
}

/// A bookable place. This is the core catalog model; the mock repository
/// returns instances of it today, the API will return the same shape later.
@immutable
class Listing {
  const Listing({
    required this.id,
    required this.title,
    required this.location,
    required this.pricePerNight,
    required this.rating,
    required this.reviewCount,
    required this.features,
    required this.highlights,
    required this.description,
    this.category = ListingCategory.stay,
    this.priceTier,
    this.isAvailable = true,
    this.isVerified = true,
  });

  final String id;
  final String title;
  final String location;
  final int pricePerNight;
  final double rating;
  final int reviewCount;

  /// Icon row on the details screen (bedrooms, bathrooms, kitchen, …).
  final List<Amenity> features;

  /// Checklist on the details screen (sea view, private pool, …).
  final List<String> highlights;

  final String description;
  final ListingCategory category;

  /// Indicative price band (1–4 → ₹–₹₹₹₹) for party venues. Null for stays,
  /// which show an exact per-night price instead.
  final int? priceTier;

  final bool isAvailable;
  final bool isVerified;
}
