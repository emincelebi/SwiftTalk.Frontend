import 'package:flutter/material.dart';

// ignore: must_be_immutable
class AuthInputFields extends StatelessWidget {
  AuthInputFields({
    super.key,
    bool isPassword = false,
    required this.hint,
    required this.icon,
    required this.controller,
  });

  final String hint;
  final IconData icon;
  final TextEditingController controller;
  bool isPassword = false;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: isPassword,
      decoration: InputDecoration(
        hintText: hint,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide.none,
        ),
        filled: true,
        fillColor: Theme.of(context).colorScheme.surface,
        prefixIcon: Icon(icon),
      ),
    );
  }
}
