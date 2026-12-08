import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:state_management/cubit_learning/cubit/todo_state.dart';

class TodoCubit extends Cubit<TodoState> {
  TodoCubit() : super(TodoState());

  Future<void> loadTodos() async {
    emit(state.copyWith(status: TodoStatus.loading));
    await Future.delayed(Duration(seconds: 1));
    emit(
      state.copyWith(
        status: TodoStatus.success,
        todos: ['Learn Bloc', 'Practice Riverpod', 'Revise GetX'],
      ),
    );
  }

  void addTodo(String title) {
    if (title.isEmpty) {
      emit(
        state.copyWith(
          status: TodoStatus.failure,
          errorMessage: 'Title cannot be empty',

          todos: [...state.todos],
        ),
      );
      return;
    }
    emit(
      state.copyWith(
        status: TodoStatus.success,
        todos: [title, ...state.todos],
      ),
    );
  }


  void removeTodo(int index){
    List<String> updated = [...state.todos];
    updated.removeAt(index);
    emit(
      state.copyWith(
        status: TodoStatus.success,
        todos: updated,
      ),
    );
  }

  void tap() => emit(state.copyWith(tapCount: state.tapCount + 1));
}
