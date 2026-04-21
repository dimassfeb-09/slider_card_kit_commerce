import 'package:flutter/material.dart';
import '../../../slider_card_kit_commerce.dart';
import '../data/showcase_mock_data.dart';

class AllProductsGridScreen extends StatelessWidget {
  const AllProductsGridScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final products = ShowcaseMockData.products;

    return Scaffold(
      backgroundColor: CommerceTheme.background,
      appBar: AppBar(
        title: const Text('Product Grid'),
        backgroundColor: Colors.white,
        foregroundColor: CommerceTheme.onSurface,
        elevation: 0,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16.0),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.65,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemCount: products.length,
        itemBuilder: (context, index) {
          return CommerceCardStandard(product: products[index]);
        },
      ),
    );
  }
}
