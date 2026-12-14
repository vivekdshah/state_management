import 'package:equatable/equatable.dart';
import 'package:state_management/bloc_learning/model/product.dart';

abstract class CartEvent extends Equatable {
  const CartEvent();

  @override
  List<Object?> get props => [];
}

class AddItem extends CartEvent {
  final Product product;

  const AddItem(this.product);

  @override
  List<Object?> get props => [product];
}

class RemoveItem extends CartEvent {
  final Product product;

  const RemoveItem(this.product);

  @override
  List<Object?> get props => [product];
}

class ClearCart extends CartEvent {}
