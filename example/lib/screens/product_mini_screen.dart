import 'package:flutter/material.dart';
import 'package:slider_card_kit_commerce/slider_card_kit_commerce.dart';
import '../data/mock_data.dart';

class ProductMiniScreen extends StatelessWidget {
  const ProductMiniScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final products = MockData.products;

    return Scaffold(
      backgroundColor: CommerceTheme.background,
      appBar: AppBar(
        title: const Text('Mini Card Showcase'),
        backgroundColor: Colors.white,
        foregroundColor: CommerceTheme.onSurface,
        elevation: 0,
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 24.0),
        children: [
          _sectionTitle('Horizontal Slider'),
          SizedBox(
            height: 220,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: products.length,
              separatorBuilder: (_, __) => const SizedBox(width: 16),
              itemBuilder: (context, index) {
                return CommerceCardMini(
                  product: products[index],
                  style: const CommerceCardStyle(
                    ratingColor: Colors.orange,
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 48),
          _sectionTitle('Compact Grid (3 Columns)'),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                childAspectRatio: 0.65,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: products.length,
              itemBuilder: (context, index) {
                return CommerceCardMini(product: products[index]);
              },
            ),
          ),
          const SizedBox(height: 48),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Text(
        title,
        style: CommerceTheme.headline.copyWith(fontSize: 18),
      ),
    );
  }
}
