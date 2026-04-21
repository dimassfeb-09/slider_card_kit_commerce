import 'package:flutter/material.dart';
import '../../core/models/commerce_product_model.dart';
import '../../core/models/commerce_card_style.dart';
import '../../core/theme/commerce_theme.dart';

/// Smallest and most compact variation, ideal for horizontal sliders/carousels.
class CommerceCardMini extends StatelessWidget {
  final CommerceProductModel product;
  final CommerceCardStyle? style;

  const CommerceCardMini({super.key, required this.product, this.style});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 172,
      decoration: BoxDecoration(
        color: style?.backgroundColor ?? CommerceTheme.surfaceLowest,
        borderRadius: CommerceTheme.cardRadius,
        boxShadow: CommerceTheme.cardShadow,
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image Area with "+" Button Overlay
          Flexible(
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: CommerceTheme.buttonRadius,
                  child: Container(
                    constraints: const BoxConstraints(maxHeight: 120),
                    width: double.infinity,
                    child: product.imageWidget,
                  ),
                ),
                Positioned(
                  bottom: 8,
                  right: 8,
                  child: InkWell(
                    onTap: product.onAddToCart,
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.9),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                      child: Icon(
                        Icons.add,
                        color: style?.primaryColor ?? CommerceTheme.primary,
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          Text(
            product.title,
            style: CommerceTheme.headline.copyWith(
              color: style?.titleColor,
              fontSize: 14,
              letterSpacing: -0.2,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),

          const SizedBox(height: 4),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '\$${product.price.toStringAsFixed(0)}',
                style: CommerceTheme.headline.copyWith(
                  color: style?.priceColor,
                  fontSize: 16,
                ),
              ),
              if (product.rating != null)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.star,
                      color: style?.ratingColor ?? CommerceTheme.ratingStar,
                      size: 10,
                    ),
                    const SizedBox(width: 2),
                    Text(
                      product.rating!.toStringAsFixed(1),
                      style: CommerceTheme.bodyMedium.copyWith(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ],
      ),
    );
  }
}
