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

const List<Listing> kMockListings = <Listing>[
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
  Listing(
    id: 'lakeside-banquet-lawn',
    title: 'Lakeside Banquet Lawn',
    location: 'City Palace Road, Udaipur',
    pricePerNight: 36000,
    rating: 4.7,
    reviewCount: 54,
    category: ListingCategory.party,
    features: <Amenity>[
      Amenity(Icons.groups_outlined, '500 Guests'),
      Amenity(Icons.restaurant_outlined, 'Catering'),
      Amenity(Icons.local_parking_outlined, 'Valet'),
      Amenity(Icons.music_note_outlined, 'DJ'),
      Amenity(Icons.ac_unit_outlined, 'AC Hall'),
    ],
    highlights: <String>[
      'Lake view',
      'In-house catering',
      'Decor included',
      'Ample parking',
    ],
    description:
        'Sprawling lakeside lawn for weddings and large celebrations, with '
        'in-house catering, decor and valet parking.',
  ),
];
