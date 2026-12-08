import 'package:equatable/equatable.dart';

enum TodoStatus { initial, loading, success, failure }

class TodoState extends Equatable {
  final List<String> todos;
  final TodoStatus status;
  final String? errorMessage;
  final int tapCount;

  const TodoState({
    this.todos = const [],
    this.status = TodoStatus.initial,
    this.errorMessage,
    this.tapCount = 0,
  });

  int get todoCount => todos.length;

  TodoState copyWith({
    List<String>? todos,
    TodoStatus? status,
    String? errorMessage,
    int? tapCount,
  }) {
    return TodoState(
      todos: todos ?? this.todos,
      status: status ?? this.status,
      errorMessage: errorMessage,
      tapCount: tapCount ?? this.tapCount,
    );
  }

  @override
  List<Object?> get props => [todos, status, errorMessage, tapCount];
}
