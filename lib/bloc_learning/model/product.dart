import 'package:equatable/equatable.dart';

class Product extends Equatable {
  final int id;
  final String name;
  final double price;

  const Product({required this.id, required this.name, required this.price});

  @override
  // TODO: implement props
  List<Object?> get props => [id];
}

class CartItem extends Equatable{

  final Product product;
  final int quantity;

  const CartItem({required this.product, required this.quantity,});

  CartItem copyWith({int? quantity}) =>
      CartItem(product: product, quantity: quantity ?? this.quantity);

  double get subtotal => product.price * quantity;
  @override
  // TODO: implement props
  List<Object?> get props => [product,quantity];
}