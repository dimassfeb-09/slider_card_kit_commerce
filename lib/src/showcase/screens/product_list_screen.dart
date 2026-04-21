import 'package:flutter/material.dart';
import '../../../slider_card_kit_commerce.dart';
import '../data/showcase_mock_data.dart';

class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final products = ShowcaseMockData.products;

    return Scaffold(
      backgroundColor: CommerceTheme.background,
      appBar: AppBar(
        title: const Text('Product List'),
        backgroundColor: Colors.white,
        foregroundColor: CommerceTheme.onSurface,
        elevation: 0,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16.0),
        itemCount: products.length,
        separatorBuilder: (context, index) => const SizedBox(height: 16),
        itemBuilder: (context, index) {
          return CommerceCardList(product: products[index]);
        },
      ),
    );
  }
}
