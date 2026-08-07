import 'package:flutter/material.dart';
import 'card_skeleton.dart';

/// Repeats [CardSkeleton] to placeholder an entire list while loading.
class ListSkeleton extends StatelessWidget {
  final int itemCount;
  final double itemHeight;

  const ListSkeleton({super.key, this.itemCount = 6, this.itemHeight = 88});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: itemCount,
      itemBuilder: (context, index) => CardSkeleton(height: itemHeight),
    );
  }
}
