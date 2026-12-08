import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:state_management/cubit_learning/cubit/todo_cubit.dart';
import 'package:state_management/cubit_learning/screen/todo_screen.dart';

class CubitApp extends StatelessWidget {
  const CubitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // BLOC PROVIDER: creates the cubit, shares it with all children
      home: BlocProvider(
        create: (_) => TodoCubit()..loadTodos(),
        child: const TodoScreen(),
      ),
    );
  }
}