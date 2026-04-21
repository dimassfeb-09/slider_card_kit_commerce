import 'package:flutter/material.dart';
import 'package:slider_card_kit_commerce/slider_card_kit_commerce.dart';
import '../data/mock_data.dart';

class CustomColorScreen extends StatelessWidget {
  const CustomColorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final products = MockData.products;

    // Custom Dark Style
    const darkStyle = CommerceCardStyle(
      backgroundColor: Color(0xFF1E1E2C),
      titleColor: Colors.white,
      priceColor: Color(0xFFBB86FC),
      categoryColor: Color(0xFF03DAC6),
      surfaceColor: Color(0xFF2D2D3F),
      primaryColor: Color(0xFFBB86FC),
      buttonTextColor: Colors.black,
      ratingColor: Colors.amber,
    );

    // Custom Brand Style (e.g., Orange/Warm)
    const brandStyle = CommerceCardStyle(
      backgroundColor: Color(0xFFFFF5F0),
      primaryColor: Color(0xFFFF6F00),
      categoryColor: Color(0xFFBF360C),
      titleColor: Color(0xFF3E2723),
      ratingColor: Color(0xFFFFD600),
    );

    return Scaffold(
      backgroundColor: CommerceTheme.background,
      appBar: AppBar(
        title: const Text('Custom Color Showcase'),
        backgroundColor: Colors.white,
        foregroundColor: CommerceTheme.onSurface,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _label('Dark Mode Theme'),
          CommerceCardLarge(product: products[0], style: darkStyle),
          const SizedBox(height: 32),
          _label('Brand Identity (Orange)'),
          CommerceCardStandard(product: products[4], style: brandStyle),
          const SizedBox(height: 32),
          _label('Compact Slider (Custom Colors)'),
          SizedBox(
            height: 200,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: products.length,
              separatorBuilder: (_, __) => const SizedBox(width: 16),
              itemBuilder: (context, index) {
                return CommerceCardMini(
                  product: products[index],
                  style: brandStyle,
                );
              },
            ),
          ),
          const SizedBox(height: 48),
        ],
      ),
    );
  }

  Widget _label(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Text(text, style: CommerceTheme.headline.copyWith(fontSize: 16)),
    );
  }
}
