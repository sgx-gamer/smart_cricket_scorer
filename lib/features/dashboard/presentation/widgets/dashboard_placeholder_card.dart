import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/animations/fade_slide_in.dart';

/// Placeholder card representing a not-yet-built module on the
/// dashboard shell. Each phase replaces the corresponding card's
/// `onTap` with real navigation once that feature ships.
class DashboardPlaceholderCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final String phaseLabel;
  final bool isAvailable;
  final VoidCallback? onTap;

  const DashboardPlaceholderCard({
    super.key,
    required this.title,
    required this.icon,
    required this.phaseLabel,
    this.isAvailable = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return FadeSlideIn(
      child: Card(
        child: InkWell(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          onTap: isAvailable
              ? onTap
              : () => ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('$title arrives in $phaseLabel')),
                  ),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(AppSpacing.sm),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                  ),
                  child: Icon(icon, color: AppColors.primary),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(title, style: Theme.of(context).textTheme.titleSmall),
                const SizedBox(height: 2),
                Text(
                  isAvailable ? 'Available' : phaseLabel,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: isAvailable
                            ? AppColors.success
                            : AppColors.textSecondaryLight,
                      ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
