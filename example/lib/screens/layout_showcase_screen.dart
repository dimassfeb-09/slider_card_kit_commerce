import 'package:flutter/material.dart';
import 'package:slider_card_kit_commerce/slider_card_kit_commerce.dart';
import '../data/mock_data.dart';

class LayoutShowcaseScreen extends StatelessWidget {
  const LayoutShowcaseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final products = MockData.products;

    return Scaffold(
      backgroundColor: CommerceTheme.background,
      appBar: AppBar(
        title: const Text('Layout Showcase'),
        backgroundColor: Colors.white,
        foregroundColor: CommerceTheme.onSurface,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionTitle('CommerceCardLarge'),
            CommerceCardLarge(product: products[0]),

            const SizedBox(height: 32),
            _sectionTitle('CommerceCardList'),
            CommerceCardList(product: products[1]),

            const SizedBox(height: 32),
            _sectionTitle('CommerceCardStandard (Grid Item)'),
            SizedBox(
              width: MediaQuery.of(context).size.width * 0.5 - 24,
              child: CommerceCardStandard(product: products[3]),
            ),

            const SizedBox(height: 32),
            _sectionTitle('CommerceCardMini (Compact)'),
            CommerceCardMini(product: products[2]),

            const SizedBox(height: 48),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: CommerceTheme.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              'UI',
              style: CommerceTheme.labelSmall.copyWith(fontSize: 10),
            ),
          ),
          const SizedBox(width: 8),
          Text(title, style: CommerceTheme.headline.copyWith(fontSize: 16)),
        ],
      ),
    );
  }
}
