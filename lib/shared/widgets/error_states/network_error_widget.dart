import 'package:flutter/material.dart';
import 'error_state_widget.dart';

/// Specialized error state for offline scenarios. Note: per the
/// Offline-First policy, this should be rare — most screens should
/// keep working from local Isar data even without a connection. Use
/// this only where an operation genuinely requires connectivity
/// (e.g. cloud-only actions added in later phases).
class NetworkErrorWidget extends StatelessWidget {
  final VoidCallback? onRetry;

  const NetworkErrorWidget({super.key, this.onRetry});

  @override
  Widget build(BuildContext context) {
    return ErrorStateWidget(
      icon: Icons.wifi_off_rounded,
      message: 'No internet connection. Your work is saved locally and '
          'will sync automatically once you\'re back online.',
      onRetry: onRetry,
    );
  }
}
