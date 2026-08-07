import 'package:flutter/material.dart';

/// Low-emphasis text button (e.g. "Forgot password?", "Skip").
class TextAppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;

  const TextAppButton({super.key, required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return TextButton(onPressed: onPressed, child: Text(label));
  }
}
