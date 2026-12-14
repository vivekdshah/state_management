import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:state_management/riverpod_learning/models/product.dart';
import 'package:state_management/riverpod_learning/screens/cart_screen.dart';

import '../providers/cart_provider.dart';

const products = [
  Product(id: 1, name: 'Headphones', price: 59.99),
  Product(id: 2, name: 'Keyboard', price: 39.50),
  Product(id: 3, name: 'Mouse', price: 19.99),
  Product(id: 4, name: 'Monitor', price: 189.00),
];

class ProductListScreen extends ConsumerWidget {
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // ref.listen: one-time side effect, no rebuild
    ref.listen<int>(cartCountProvider, (previous, next) {
      if (next > (previous ?? 0)) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            const SnackBar(
              content: Text('Added to cart'),
              duration: Duration(milliseconds: 800),
            ),
          );
      }
    });
    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
        actions: const [CartBadge()],
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return ListTile(
            title: Text(product.name),
            subtitle: Text('\$${product.price.toStringAsFixed(2)}'),
            trailing: ElevatedButton(
              // ref.read for actions, never ref.watch inside callbacks
              onPressed: () => ref.read(cartProvider.notifier).addItem(product),
              child: const Text('Add'),
            ),
          );
        },
      ),
    );
  }
}

class CartBadge extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(cartCountProvider);
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: Badge(
        isLabelVisible: count > 0,
        label: Text('$count'),
        child: IconButton(
          icon: const Icon(Icons.shopping_cart),
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const CartScreen()),
          ),
        ),
      ),
    );
  }
}
