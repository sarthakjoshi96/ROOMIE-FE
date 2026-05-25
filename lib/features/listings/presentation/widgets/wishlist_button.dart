import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';

/// Heart toggle. Local state only for now; persisting wishlists waits on the
/// backend. Set [onImage] when placed over a photo to get a white circular
/// backing for contrast.
class WishlistButton extends StatefulWidget {
  const WishlistButton({super.key, this.size = 22, this.onImage = false});

  final double size;
  final bool onImage;

  @override
  State<WishlistButton> createState() => _WishlistButtonState();
}

class _WishlistButtonState extends State<WishlistButton> {
  bool _saved = false;

  @override
  Widget build(BuildContext context) {
    final Widget icon = Icon(
      _saved ? Icons.favorite_rounded : Icons.favorite_border_rounded,
      size: widget.size,
      color: _saved ? AppColors.accent : AppColors.textSecondary,
    );

    return GestureDetector(
      onTap: () => setState(() => _saved = !_saved),
      behavior: HitTestBehavior.opaque,
      child: widget.onImage
          ? Container(
              padding: const EdgeInsets.all(6),
              decoration: const BoxDecoration(
                color: AppColors.background,
                shape: BoxShape.circle,
              ),
              child: icon,
            )
          : icon,
    );
  }
}
