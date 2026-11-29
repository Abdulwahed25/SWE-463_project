import 'package:flutter/material.dart';

import '../theme.dart';
import 'photo_view.dart';
import 'status_badge.dart';

/// Card used in the Home and My Listings grids.
/// Shows a photo, status badge, favorite button, title, price and location.
class ListingCard extends StatelessWidget {
  const ListingCard({
    super.key,
    required this.title,
    required this.price,
    required this.location,
    this.photo = '',
    this.isSold = false,
    this.isFavorite = false,
    this.onTap,
    this.onFavorite,
  });

  final String title;
  final double price;
  final String location;
  final String photo;
  final bool isSold;
  final bool isFavorite;
  final VoidCallback? onTap;
  final VoidCallback? onFavorite;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final cardRadius = BorderRadius.circular(16);

    return Opacity(
      opacity: isSold ? 0.72 : 1,
      child: Card(
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: cardRadius),
        child: InkWell(
          borderRadius: cardRadius,
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Photo area (grey placeholder when the listing has no photo)
              Stack(
                children: [
                  PhotoView(photo: photo, height: 118, width: double.infinity),
                  Positioned(
                    top: 8,
                    left: 8,
                    child: StatusBadge(isSold: isSold),
                  ),
                  Positioned(
                    top: 6,
                    right: 6,
                    child: IconButton(
                      onPressed: onFavorite,
                      tooltip: 'Favorite',
                      visualDensity: VisualDensity.compact,
                      style: IconButton.styleFrom(
                        backgroundColor: colorScheme.surface.withValues(
                          alpha: 0.94,
                        ),
                        foregroundColor: SouqColors.teal,
                      ),
                      icon: Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_border,
                        size: 18,
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: colorScheme.onSurface,
                        height: 1.25,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'SAR ${price.toStringAsFixed(0)}',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: isSold ? colorScheme.onSurfaceVariant : SouqColors.teal,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      location,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}