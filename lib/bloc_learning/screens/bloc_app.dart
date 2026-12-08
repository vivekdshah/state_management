
// ignore: depend_on_referenced_packages
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:state_management/bloc_learning/bloc/cart_bloc.dart';
import 'package:state_management/bloc_learning/screens/product_list_screen.dart';


class BlocApp extends StatelessWidget {
  const BlocApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BlocProvider(
        create: (_) => CartBloc(),
        child: const ProductListScreen(),
      ),
    );
  }
}