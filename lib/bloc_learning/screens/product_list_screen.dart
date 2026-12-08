
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:state_management/bloc_learning/bloc/cart_bloc.dart';
import 'package:state_management/bloc_learning/bloc/cart_event.dart';
import 'package:state_management/bloc_learning/bloc/cart_state.dart';
import 'package:state_management/bloc_learning/model/product.dart';
import 'package:state_management/bloc_learning/screens/cart_screen.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  final products = [
    Product(id: 1, name: 'Headphones', price: 59.99),
    Product(id: 2, name: 'Keyboard', price: 39.50),
    Product(id: 3, name: 'Mouse', price: 19.99),
    Product(id: 4, name: 'Monitor', price: 189.00),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
        actions: [
          BlocSelector<CartBloc, CartState, int>(
            selector: (state) => state.totalCount,
            builder: (context, count) => Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Material(
                child: Badge(
                  isLabelVisible: count > 0,
                  label: Text('$count'),
                  child: IconButton(
                    icon: const Icon(Icons.shopping_cart),
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => BlocProvider.value(
                          value: context.read<CartBloc>(),
                          child: const CartScreen(),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: BlocListener<CartBloc, CartState>(

        listenWhen: (prev, curr) => curr.totalCount > prev.totalCount,
        listener: (context, state) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              const SnackBar(
                content: Text('Added to cart'),
                duration: Duration(milliseconds: 800),
              ),
            );
        },
        child: ListView.builder(
          itemCount: products.length,
          itemBuilder: (context, index) {
            final product = products[index];
            return ListTile(
              title: Text(product.name),
              subtitle: Text('\$${product.price.toStringAsFixed(2)}'),
              trailing: ElevatedButton(
                onPressed: () => context.read<CartBloc>().add(AddItem(product)),
                child: const Text('Add'),
              ),
            );
          },
        ),
      ),
    );
  }
}
