import 'package:flutter/material.dart';

/// Configuration class for custom card styles.
/// Allows overriding default theme colors for specific card instances.
class CommerceCardStyle {
  /// Custom background color for the card.
  final Color? backgroundColor;

  /// Custom color for primary buttons and focus icons.
  final Color? primaryColor;

  /// Custom text color for buttons.
  final Color? buttonTextColor;

  /// Custom color for the card's surface (areas that are normally white).
  final Color? surfaceColor;

  /// Custom color for titles.
  final Color? titleColor;

  /// Custom color for prices.
  final Color? priceColor;

  /// Custom color for category labels.
  final Color? categoryColor;

  /// Custom color for rating stars.
  final Color? ratingColor;

  const CommerceCardStyle({
    this.backgroundColor,
    this.primaryColor,
    this.buttonTextColor,
    this.surfaceColor,
    this.titleColor,
    this.priceColor,
    this.categoryColor,
    this.ratingColor,
  });
}
