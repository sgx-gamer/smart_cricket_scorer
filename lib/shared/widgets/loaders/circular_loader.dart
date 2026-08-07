import 'package:flutter/material.dart';

/// Small inline loader (e.g. inside a button-adjacent area or list tile).
class CircularLoader extends StatelessWidget {
  final double size;
  final double strokeWidth;

  const CircularLoader({super.key, this.size = 20, this.strokeWidth = 2.4});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CircularProgressIndicator(strokeWidth: strokeWidth),
    );
  }
}
