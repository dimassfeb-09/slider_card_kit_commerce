import 'package:flutter/material.dart';

/// Data model representing a product in the commerce library.
class CommerceProductModel {
  /// Unique identifier for the product
  final String id;

  /// Product name/title
  final String title;

  /// Base price of the product
  final double price;

  /// Widget for the product image (to allow network, asset, etc.)
  final Widget imageWidget;

  /// Optional product category (e.g., "Audio", "Wearables")
  final String? category;

  /// Original price for discount display
  final double? originalPrice;

  /// Discount text (e.g., "15% OFF")
  final String? discountLabel;

  /// Average rating (0.0 to 5.0)
  final double? rating;

  /// Total number of reviews
  final int? reviewsCount;

  /// Short description text
  final String? description;

  /// Stock info (e.g., "In Stock", "Out of Stock")
  final String? stockStatus;

  /// Current favorite status
  final bool isFavorite;

  /// Primary action callback (e.g., open details)
  final VoidCallback? onTap;

  /// Add to cart callback
  final VoidCallback? onAddToCart;

  /// Favorite toggle callback
  final VoidCallback? onFavoriteToggle;

  const CommerceProductModel({
    required this.id,
    required this.title,
    required this.price,
    required this.imageWidget,
    this.category,
    this.originalPrice,
    this.discountLabel,
    this.rating,
    this.reviewsCount,
    this.description,
    this.stockStatus,
    this.isFavorite = false,
    this.onTap,
    this.onAddToCart,
    this.onFavoriteToggle,
  });
}
