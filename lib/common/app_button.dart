import 'package:flutter/material.dart';

class AppButton extends StatelessWidget {
  final VoidCallback function;
  final String title;

  const AppButton({super.key, required this.function, required this.title});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: function,
      child: Text(
        title,
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),
    );
  }
}
