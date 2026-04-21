import 'package:flutter/material.dart';
import '../../core/models/commerce_product_model.dart';
import '../../core/models/commerce_card_style.dart';
import '../../core/theme/commerce_theme.dart';

/// Standard vertical variation, optimized for grid layouts (usually 2 columns).
class CommerceCardStandard extends StatelessWidget {
  final CommerceProductModel product;
  final CommerceCardStyle? style;

  const CommerceCardStandard({super.key, required this.product, this.style});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: style?.backgroundColor ?? CommerceTheme.surfaceLowest,
        borderRadius: CommerceTheme.cardRadius,
        boxShadow: CommerceTheme.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image Area with Favorite Icon Overlay
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(CommerceTheme.radiusLg),
                  topRight: Radius.circular(CommerceTheme.radiusLg),
                ),
                child: SizedBox(
                  height: 180,
                  width: double.infinity,
                  child: product.imageWidget,
                ),
              ),
              Positioned(
                top: 12,
                right: 12,
                child: GestureDetector(
                  onTap: product.onFavoriteToggle,
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.5),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Icon(
                        product.isFavorite
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: product.isFavorite
                            ? Colors.red
                            : (style?.primaryColor ??
                                  CommerceTheme.onSurfaceVariant),
                        size: 18,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),

          // Content Area
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (product.category != null)
                  Text(
                    product.category!.toUpperCase(),
                    style: CommerceTheme.labelSmall.copyWith(
                      color: style?.categoryColor ?? CommerceTheme.primary,
                      fontSize: 10,
                    ),
                  ),
                const SizedBox(height: 4),
                Text(
                  product.title,
                  style: CommerceTheme.headline.copyWith(
                    color: style?.titleColor,
                    fontSize: 16,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),

                const SizedBox(height: 12),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '\$${product.price.toStringAsFixed(0)}',
                      style: CommerceTheme.headline.copyWith(
                        color: style?.priceColor,
                        fontSize: 18,
                      ),
                    ),
                    GestureDetector(
                      onTap: product.onTap,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Details',
                            style: CommerceTheme.bodyMedium.copyWith(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color:
                                  style?.primaryColor ?? CommerceTheme.primary,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Icon(
                            Icons.arrow_forward,
                            color: style?.primaryColor ?? CommerceTheme.primary,
                            size: 14,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
