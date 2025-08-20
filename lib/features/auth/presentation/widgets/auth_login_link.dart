import 'package:flutter/material.dart';

class AuthLoginLink extends StatelessWidget {
  final VoidCallback onTap;
  final String title;
  final String subtitle;
  const AuthLoginLink({
    super.key,
    required this.onTap,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: onTap,
        child: RichText(
          text: TextSpan(
            text: title,
            style: const TextStyle(color: Colors.black),
            children: [
              TextSpan(
                text: subtitle,
                style: TextStyle(color: Colors.grey[200]),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
