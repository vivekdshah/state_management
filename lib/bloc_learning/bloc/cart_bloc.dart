import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:state_management/bloc_learning/bloc/cart_event.dart';
import 'package:state_management/bloc_learning/bloc/cart_state.dart';
import 'package:state_management/bloc_learning/model/product.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(CartState()) {
    on<AddItem>(_onAddItem);
    on<RemoveItem>(_onRemoveItem);
    on<ClearCart>((event, emit) => emit( CartState()));
  }

  void _onAddItem(AddItem event, Emitter<CartState> emit) {
    final items = List<CartItem>.from(state.items);
    final index = items.indexWhere((i) => i.product.id == event.product.id);
    if (index >= 0) {
      items[index] = items[index].copyWith(quantity: items[index].quantity + 1);
    } else {
      items.add(CartItem(product: event.product, quantity: 1));
    }
    emit(CartState(items: items));
  }

  void _onRemoveItem(RemoveItem event, Emitter<CartState> emit) {
    final items = List<CartItem>.from(state.items);
    final index = items.indexWhere((i) => i.product.id == event.product.id);
    if (index < 0) return;

    if (items[index].quantity > 1) {
      items[index] = items[index].copyWith(quantity: items[index].quantity - 1);
    } else {
      items.removeAt(index);
    }
    emit(CartState(items: items));
  }

}
