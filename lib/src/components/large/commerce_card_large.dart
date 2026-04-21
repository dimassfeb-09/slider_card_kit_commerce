import 'package:flutter/material.dart';

import '../../../slider_card_kit_commerce.dart';
import '../../core/models/commerce_card_style.dart';

/// Large variation of the product card, typically used for hero sections or featured products.
class CommerceCardLarge extends StatelessWidget {
  final CommerceProductModel product;
  final CommerceCardStyle? style;

  const CommerceCardLarge({super.key, required this.product, this.style});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: style?.backgroundColor ?? CommerceTheme.surfaceLowest,
        borderRadius: CommerceTheme.cardRadius,
        boxShadow: CommerceTheme.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image Area with Badge Overlay
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(CommerceTheme.radiusLg),
                  topRight: Radius.circular(CommerceTheme.radiusLg),
                ),
                child: SizedBox(
                  height: 320,
                  width: double.infinity,
                  child: product.imageWidget,
                ),
              ),
              if (product.discountLabel != null)
                Positioned(
                  top: 16,
                  left: 16,
                  child: CommerceDiscountBadge(text: product.discountLabel!),
                ),
            ],
          ),

          // Content Area
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (product.category != null)
                            Text(
                              product.category!.toUpperCase(),
                              style: CommerceTheme.labelSmall.copyWith(
                                color:
                                    style?.categoryColor ??
                                    CommerceTheme.primary,
                                fontSize: 10,
                              ),
                            ),
                          const SizedBox(height: 4),
                          Text(
                            product.title,
                            style: CommerceTheme.headline.copyWith(
                              color: style?.titleColor,
                              fontSize: 20,
                              height: 1.2,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '\$${product.price.toStringAsFixed(0)}',
                          style: CommerceTheme.headline.copyWith(
                            color: style?.priceColor,
                            fontSize: 20,
                          ),
                        ),
                        if (product.originalPrice != null)
                          Text(
                            '\$${product.originalPrice!.toStringAsFixed(0)}',
                            style: CommerceTheme.bodyMedium.copyWith(
                              decoration: TextDecoration.lineThrough,
                              fontSize: 12,
                              color: CommerceTheme.outline,
                            ),
                          ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    if (product.rating != null)
                      CommerceRatingBar(
                        rating: product.rating!,
                        reviewsCount: product.reviewsCount,
                        starColor: style?.ratingColor,
                      ),
                    if (product.stockStatus != null)
                      Text(
                        product.stockStatus!,
                        style: CommerceTheme.bodyMedium.copyWith(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF5A5893), // secondary in HTML
                        ),
                      ),
                  ],
                ),

                const SizedBox(height: 24),

                CommercePrimaryButton(
                  text: 'Add to Cart',
                  icon: Icons.shopping_cart_outlined,
                  onPressed: product.onAddToCart,
                  backgroundColor: style?.primaryColor,
                  textColor: style?.buttonTextColor,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
