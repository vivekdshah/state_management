import 'package:equatable/equatable.dart';
import 'package:state_management/bloc_learning/model/product.dart';

class CartState extends Equatable {
  List<CartItem> items;

  CartState({this.items = const []});

  int get totalCount => items.fold(0, (sum, i) => sum + i.quantity);

  double get totalPrice => items.fold(0.0, (sum, i) => sum + i.subtotal);

  @override
  List<Object> get props => [items];
}
