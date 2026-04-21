import 'package:flutter/material.dart';
import '../theme/commerce_theme.dart';

/// Small reusable badge for displaying discount percentages.
class CommerceDiscountBadge extends StatelessWidget {
  final String text;
  final Color? backgroundColor;
  final Color? textColor;

  const CommerceDiscountBadge({
    super.key,
    required this.text,
    this.backgroundColor,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: backgroundColor ?? const Color(0xFFFFDBC6), // tertiary fixed in HTML
        borderRadius: BorderRadius.circular(CommerceTheme.radiusDefault),
      ),
      child: Text(
        text,
        style: CommerceTheme.labelSmall.copyWith(
          color: textColor ?? const Color(0xFF7D2D00), // on-tertiary-fixed-variant
          fontSize: 10,
        ),
      ),
    );
  }
}

/// Small reusable rating widget (Star + Score + optional reviews count).
class CommerceRatingBar extends StatelessWidget {
  final double rating;
  final int? reviewsCount;
  final bool showReviews;
  final Color? starColor;

  const CommerceRatingBar({
    super.key,
    required this.rating,
    this.reviewsCount,
    this.showReviews = true,
    this.starColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.star, color: starColor ?? CommerceTheme.ratingStar, size: 16),
        const SizedBox(width: 4),
        Text(
          rating.toStringAsFixed(1),
          style: CommerceTheme.bodyMedium.copyWith(
            fontWeight: FontWeight.w600,
            color: CommerceTheme.onSurface,
          ),
        ),
        if (showReviews && reviewsCount != null) ...[
          const SizedBox(width: 4),
          Text(
            '($reviewsCount reviews)',
            style: CommerceTheme.bodyMedium.copyWith(
              fontSize: 12,
              color: CommerceTheme.outline,
            ),
          ),
        ],
      ],
    );
  }
}

/// A standard action button with the theme's styling.
class CommercePrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final IconData? icon;
  final Color? backgroundColor;
  final Color? textColor;

  const CommercePrimaryButton({
    super.key,
    required this.text,
    this.onPressed,
    this.icon,
    this.backgroundColor,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: backgroundColor,
          gradient: backgroundColor == null
              ? const LinearGradient(
                  colors: [
                    CommerceTheme.primary,
                    CommerceTheme.primaryContainer
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
          borderRadius: CommerceTheme.buttonRadius,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(icon, color: textColor ?? Colors.white, size: 18),
              const SizedBox(width: 8),
            ],
            Text(
              text,
              style: CommerceTheme.bodyMedium.copyWith(
                color: textColor ?? Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
