import 'package:flutter/material.dart';

import '../models/destination.dart';
import '../models/listing.dart';

/// Hard-coded sample data used until the backend exists. Keep all mock content
/// here so screens stay free of literals and the real API can replace just the
/// repository.

const List<Destination> kMockDestinations = <Destination>[
  Destination(name: 'Goa', stayCount: 2450),
  Destination(name: 'Manali', stayCount: 1320),
  Destination(name: 'Udaipur', stayCount: 890),
  Destination(name: 'Pondicherry', stayCount: 640),
];

/// Party-venue event categories shown on the home screen.
const List<String> kPartyCategories = <String>[
  'Wedding',
  'Birthday',
  'Corporate',
  'Social Events',
];

// Shared party-venue feature/highlight sets to keep the mock concise.
const List<Amenity> _venueFeatures = <Amenity>[
  Amenity(Icons.meeting_room_outlined, 'Indoor'),
  Amenity(Icons.groups_outlined, '150–500 Guests'),
  Amenity(Icons.local_parking_outlined, 'Parking'),
  Amenity(Icons.restaurant_outlined, 'Catering'),
  Amenity(Icons.ac_unit_outlined, 'AC Hall'),
];

const List<String> _venueHighlights = <String>[
  'Elegant Interiors',
  'Valet Parking',
  'In-house Catering',
  'DJ Allowed',
  'Decorations',
  'Stage & Lighting',
  'Bridal Room',
  'Power Backup',
  'CCTV Security',
];

const String _venueDescription =
    'A luxurious banquet hall with modern amenities, perfect for weddings, '
    'receptions and corporate events.';

const List<Listing> kMockListings = <Listing>[
  // ── Stays ──────────────────────────────────────────────────────────────────
  Listing(
    id: 'sea-view-villa',
    title: 'Sea View Villa',
    location: 'Candolim, Goa',
    pricePerNight: 12500,
    rating: 4.8,
    reviewCount: 120,
    features: <Amenity>[
      Amenity(Icons.bed_outlined, '2 Bedrooms'),
      Amenity(Icons.bathtub_outlined, '2 Bathrooms'),
      Amenity(Icons.kitchen_outlined, 'Kitchen'),
      Amenity(Icons.wifi_rounded, 'Wi-Fi'),
      Amenity(Icons.pool_outlined, 'Pool'),
    ],
    highlights: <String>[
      'Sea view',
      'Private Pool',
      'Free Parking',
      'Air Conditioning',
      'Beach Access',
      'Pet Friendly',
      'Garden',
      'Power Backup',
      'CCTV Security',
      'Caretaker',
      'Bonfire',
    ],
    description:
        'Beautiful sea facing villa with private pool, lush garden, fully '
        'equipped kitchen and premium amenities.',
  ),
  Listing(
    id: 'cozy-studio-apartment',
    title: 'Cozy Studio Apartment',
    location: 'Siolim, Goa',
    pricePerNight: 2499,
    rating: 4.5,
    reviewCount: 70,
    features: <Amenity>[
      Amenity(Icons.bed_outlined, '1 Bedroom'),
      Amenity(Icons.bathtub_outlined, '1 Bathroom'),
      Amenity(Icons.kitchen_outlined, 'Kitchen'),
      Amenity(Icons.wifi_rounded, 'Wi-Fi'),
      Amenity(Icons.local_parking_outlined, 'Parking'),
    ],
    highlights: <String>[
      'Balcony',
      'Free Parking',
      'Air Conditioning',
      'Workspace',
    ],
    description:
        'Compact, modern studio close to the beach — perfect for couples and '
        'solo travellers looking for a quiet getaway.',
  ),
  Listing(
    id: 'hillside-cottage',
    title: 'Hillside Cottage',
    location: 'Old Manali, Manali',
    pricePerNight: 3499,
    rating: 4.6,
    reviewCount: 86,
    features: <Amenity>[
      Amenity(Icons.bed_outlined, '3 Bedrooms'),
      Amenity(Icons.bathtub_outlined, '2 Bathrooms'),
      Amenity(Icons.fireplace_outlined, 'Fireplace'),
      Amenity(Icons.wifi_rounded, 'Wi-Fi'),
      Amenity(Icons.local_parking_outlined, 'Parking'),
    ],
    highlights: <String>[
      'Mountain view',
      'Bonfire',
      'Free Parking',
      'Pet Friendly',
    ],
    description:
        'Wooden cottage with sweeping mountain views, a cozy fireplace and a '
        'large deck — ideal for a family retreat.',
  ),

  // ── Party venues ─────────────────────────────────────────────────────────────
  Listing(
    id: 'the-grand-palace',
    title: 'The Grand Palace',
    location: 'Andheri, Mumbai',
    pricePerNight: 150000,
    priceTier: 4,
    rating: 4.6,
    reviewCount: 128,
    category: ListingCategory.party,
    features: _venueFeatures,
    highlights: _venueHighlights,
    description: _venueDescription,
  ),
  Listing(
    id: 'skyline-banquets',
    title: 'Skyline Banquets',
    location: 'Borivali, Mumbai',
    pricePerNight: 95000,
    priceTier: 3,
    rating: 4.4,
    reviewCount: 96,
    category: ListingCategory.party,
    features: _venueFeatures,
    highlights: _venueHighlights,
    description: _venueDescription,
  ),
  Listing(
    id: 'green-leaf-lawn',
    title: 'Green Leaf Lawn',
    location: 'Malad, Mumbai',
    pricePerNight: 85000,
    priceTier: 3,
    rating: 4.3,
    reviewCount: 88,
    category: ListingCategory.party,
    features: <Amenity>[
      Amenity(Icons.grass_outlined, 'Open Lawn'),
      Amenity(Icons.groups_outlined, '300–800 Guests'),
      Amenity(Icons.local_parking_outlined, 'Valet'),
      Amenity(Icons.restaurant_outlined, 'Catering'),
      Amenity(Icons.music_note_outlined, 'DJ'),
    ],
    highlights: _venueHighlights,
    description: _venueDescription,
  ),
  Listing(
    id: 'regal-celebration',
    title: 'Regal Celebration',
    location: 'Chembur, Mumbai',
    pricePerNight: 110000,
    priceTier: 3,
    rating: 4.5,
    reviewCount: 72,
    category: ListingCategory.party,
    features: _venueFeatures,
    highlights: _venueHighlights,
    description: _venueDescription,
  ),
  Listing(
    id: 'royal-garden',
    title: 'Royal Garden',
    location: 'Ghatkopar, Mumbai',
    pricePerNight: 70000,
    priceTier: 2,
    rating: 4.2,
    reviewCount: 65,
    category: ListingCategory.party,
    features: _venueFeatures,
    highlights: _venueHighlights,
    description: _venueDescription,
  ),
];
