import 'package:flutter/material.dart';

import '../../../../core/constants/app_dimensions.dart';

/// Placeholder for a listing photo. Renders a soft gradient with an icon so the
/// catalog looks right before real images exist. When the backend returns
/// image URLs, swap the body for `Image.network(... errorBuilder: placeholder)`.
class ListingImage extends StatelessWidget {
  const ListingImage({
    super.key,
    this.width,
    this.height,
    this.borderRadius,
  });

  final double? width;
  final double? height;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.circular(AppDimensions.radiusMd),
      child: Container(
        width: width,
        height: height,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: <Color>[Color(0xFFE0E4F2), Color(0xFFC8CEE6)],
          ),
        ),
        child: const Center(
          child: Icon(Icons.villa_rounded, size: 30, color: Color(0xFF98A0C2)),
        ),
      ),
    );
  }
}
