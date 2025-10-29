import 'package:flutter/material.dart';

import '../../design_system/molecules/cart_action_button.dart';
import '../../models/product_model.dart';
import '../atoms/price_tag.dart';

class ProductDetailTemplate extends StatelessWidget {
  final Product product;
  final int cartCount;
  final VoidCallback onAddToCart;
  final VoidCallback onCartTap;

  const ProductDetailTemplate({
    super.key,
    required this.product,
    required this.cartCount,
    required this.onAddToCart,
    required this.onCartTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const textColor = Color(0xFF7F5539);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          product.title,
          style: const TextStyle(color: textColor, fontWeight: FontWeight.bold),
        ),
        actions: [CartActionButton(count: cartCount, onPressed: onCartTap)],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Hero(
              tag: 'product-image-${product.id}',
              child: Container(
                color: Colors.white,
                child: Image.network(
                  product.imageUrl,
                  fit: BoxFit.contain,
                  height: 300,
                  errorBuilder: (_, __, ___) => Container(
                    color: Theme.of(
                      context,
                    ).colorScheme.surfaceContainerHighest,
                    alignment: Alignment.center,
                    child: const Icon(Icons.image_not_supported),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  product.title,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              PriceTag(price: product.price),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            product.description,
            style: theme.textTheme.bodyLarge?.copyWith(
              height: 1.5,
              color: textColor.withOpacity(0.8),
            ),
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: onAddToCart,
            icon: const Icon(Icons.add_shopping_cart),
            label: const Text('Añadir al carrito'),
          ),
        ],
      ),
    );
  }
}
