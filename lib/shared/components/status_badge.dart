import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';

/// Reusable status pill — Live / Completed / Upcoming / Synced /
/// Pending / Offline / Captain / etc. per Badge Components spec.
class StatusBadge extends StatelessWidget {
  final String label;
  final Color color;
  final IconData? icon;

  const StatusBadge({
    super.key,
    required this.label,
    required this.color,
    this.icon,
  });

  factory StatusBadge.live() =>
      const StatusBadge(label: 'LIVE', color: AppColors.live, icon: Icons.circle);

  factory StatusBadge.completed() =>
      StatusBadge(label: 'Completed', color: AppColors.completed);

  factory StatusBadge.upcoming() =>
      StatusBadge(label: 'Upcoming', color: AppColors.upcoming);

  factory StatusBadge.synced() => const StatusBadge(
      label: 'Synced', color: AppColors.synced, icon: Icons.cloud_done);

  factory StatusBadge.pendingSync() => const StatusBadge(
      label: 'Pending', color: AppColors.pendingSync, icon: Icons.cloud_upload);

  factory StatusBadge.offline() => const StatusBadge(
      label: 'Offline', color: AppColors.offline, icon: Icons.cloud_off);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 10, color: color),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
