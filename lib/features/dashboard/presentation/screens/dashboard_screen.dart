import 'package:flutter/material.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/widgets/layout/app_scaffold.dart';
import '../../../../shared/widgets/layout/responsive_container.dart';
import '../../../../shared/widgets/layout/section_header.dart';
import '../widgets/dashboard_placeholder_card.dart';

/// Dashboard shell — the central hub per the Application Flow doc.
/// Phase 0 renders a placeholder module grid only; each phase's first
/// PR replaces its module's card with real content (Live Match Card,
/// Recent Matches, Tournament Summary, etc.) without altering this
/// screen's overall structure.
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  static const _modules = [
    _ModuleDef('Teams', Icons.groups_rounded, 'Phase 2'),
    _ModuleDef('Players', Icons.person_rounded, 'Phase 3'),
    _ModuleDef('Grounds', Icons.stadium_rounded, 'Phase 4'),
    _ModuleDef('Tournaments', Icons.emoji_events_rounded, 'Phase 5'),
    _ModuleDef('Matches', Icons.sports_cricket_rounded, 'Phase 6'),
    _ModuleDef('Live Scoring', Icons.bolt_rounded, 'Phase 7'),
    _ModuleDef('Statistics', Icons.bar_chart_rounded, 'Phase 8'),
    _ModuleDef('Reports', Icons.description_rounded, 'Phase 9'),
    _ModuleDef('Notifications', Icons.notifications_rounded, 'Phase 10'),
    _ModuleDef('Settings', Icons.settings_rounded, 'Phase 10'),
    _ModuleDef('Backup', Icons.cloud_sync_rounded, 'Phase 11'),
  ];

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Dashboard',
      body: ResponsiveContainer(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeader(title: 'Welcome to Smart Cricket Scorer'),
              Text(
                'Project foundation is live. Modules unlock as each '
                'development phase ships.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: AppSpacing.lg),
              const SectionHeader(title: 'Modules'),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _modules.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: AppSpacing.sm,
                  mainAxisSpacing: AppSpacing.sm,
                  childAspectRatio: 1.3,
                ),
                itemBuilder: (context, index) {
                  final m = _modules[index];
                  return DashboardPlaceholderCard(
                    title: m.title,
                    icon: m.icon,
                    phaseLabel: m.phaseLabel,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ModuleDef {
  final String title;
  final IconData icon;
  final String phaseLabel;
  const _ModuleDef(this.title, this.icon, this.phaseLabel);
}
