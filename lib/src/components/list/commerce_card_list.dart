import 'package:flutter/material.dart';
import '../../core/models/commerce_product_model.dart';
import '../../core/models/commerce_card_style.dart';
import '../../core/theme/commerce_theme.dart';
import '../../core/shared/commerce_shared_widgets.dart';

/// Horizontal list variation of the product card, optimized for vertical scrolling lists.
class CommerceCardList extends StatelessWidget {
  final CommerceProductModel product;
  final CommerceCardStyle? style;

  const CommerceCardList({super.key, required this.product, this.style});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160,
      decoration: BoxDecoration(
        color: style?.backgroundColor ?? CommerceTheme.surfaceLowest,
        borderRadius: CommerceTheme.cardRadius,
        boxShadow: CommerceTheme.cardShadow,
      ),
      child: Row(
        children: [
          // Image Area
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(CommerceTheme.radiusLg),
              bottomLeft: Radius.circular(CommerceTheme.radiusLg),
            ),
            child: SizedBox(
              width: 140,
              height: double.infinity,
              child: product.imageWidget,
            ),
          ),

          // Content Area
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      if (product.category != null)
                        Text(
                          product.category!.toUpperCase(),
                          style: CommerceTheme.labelSmall.copyWith(
                            color:
                                style?.categoryColor ?? CommerceTheme.primary,
                            fontSize: 10,
                          ),
                        ),
                      if (product.rating != null)
                        CommerceRatingBar(
                          rating: product.rating!,
                          showReviews: false,
                          starColor: style?.ratingColor,
                        ),
                    ],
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
                  const SizedBox(height: 4),
                  if (product.description != null)
                    Expanded(
                      child: Text(
                        product.description!,
                        style: CommerceTheme.bodyMedium.copyWith(
                          fontSize: 12,
                          height: 1.4,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),

                  const SizedBox(height: 8),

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
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color:
                              style?.primaryColor?.withOpacity(0.1) ??
                              const Color(0xFFECEEF0), // surface-container
                          border: Border.all(
                            color: const Color(0x33777586),
                          ), // outline-variant alpha
                          borderRadius: CommerceTheme.buttonRadius,
                        ),
                        child: Text(
                          'Details',
                          style: CommerceTheme.bodyMedium.copyWith(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color:
                                style?.primaryColor ?? CommerceTheme.onSurface,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
