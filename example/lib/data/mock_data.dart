import 'package:flutter/material.dart';
import 'package:slider_card_kit_commerce/slider_card_kit_commerce.dart';

class MockData {
  static List<CommerceProductModel> get products => [
    CommerceProductModel(
      id: '1',
      title: 'Acoustic Pro Wireless',
      category: 'Audio',
      price: 299,
      originalPrice: 349,
      discountLabel: '15% OFF',
      rating: 4.8,
      reviewsCount: 124,
      stockStatus: 'In Stock',
      description:
          'Premium over-ear wireless headphones with noise cancellation and 40-hour battery life.',
      imageWidget: Image.network(
        'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?q=80&w=1470&auto=format&fit=crop',
        fit: BoxFit.cover,
      ),
    ),
    CommerceProductModel(
      id: '2',
      title: 'Titanium Series Smart Watch',
      category: 'Wearables',
      price: 199,
      rating: 4.6,
      description:
          'Advanced fitness tracking with an always-on titanium display. Built for the modern active lifestyle.',
      imageWidget: Image.network(
        'https://images.unsplash.com/photo-1523275335684-37898b6baf30?q=80&w=1399&auto=format&fit=crop',
        fit: BoxFit.cover,
      ),
    ),
    CommerceProductModel(
      id: '3',
      title: 'Echo Mini Speaker',
      category: 'Smart Home',
      price: 49,
      rating: 4.2,
      imageWidget: Image.network(
        'https://images.unsplash.com/photo-1589492477829-5e65395b66cc?q=80&w=1374&auto=format&fit=crop',
        fit: BoxFit.cover,
      ),
    ),
    CommerceProductModel(
      id: '4',
      title: 'Heritage Leather Briefcase',
      category: 'Accessories',
      price: 185,
      rating: 4.9,
      isFavorite: true,
      imageWidget: Image.network(
        'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?q=80&w=1469&auto=format&fit=crop',
        fit: BoxFit.cover,
      ),
    ),
    CommerceProductModel(
      id: '5',
      title: 'Mechanical Keyboard RGB',
      category: 'Gaming',
      price: 129,
      rating: 4.7,
      imageWidget: Image.network(
        'https://images.unsplash.com/photo-1511467687858-23d96c32e4ae?q=80&w=1470&auto=format&fit=crop',
        fit: BoxFit.cover,
      ),
    ),
    CommerceProductModel(
      id: '6',
      title: 'Ultra HD 4K Camera',
      category: 'Photography',
      price: 899,
      rating: 4.5,
      imageWidget: Image.network(
        'https://images.unsplash.com/photo-1516035069371-29a1b244cc32?q=80&w=1338&auto=format&fit=crop',
        fit: BoxFit.cover,
      ),
    ),
  ];
}
