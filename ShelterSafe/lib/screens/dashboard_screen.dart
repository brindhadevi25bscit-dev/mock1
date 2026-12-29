import 'package:flutter/material.dart';
import '../data/disasters_data.dart';
import '../data/learning_data.dart';
import '../models/app_models.dart';
import '../services/storage_service.dart';
import '../theme/app_theme.dart';
import '../utils/emergency_actions.dart';
import '../widgets/illustrations.dart';
import 'disaster_guide_screen.dart';
import 'emergency_contacts_screen.dart';
import 'shelter_info_screen.dart';
import 'welcome_screen.dart';

class DashboardScreen extends StatelessWidget {
  final ValueChanged<int> onNavigateTab;

  const DashboardScreen({super.key, required this.onNavigateTab});

  void _openShelterInfo(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const ShelterInfoScreen()),
    );
  }

  void _openGuide(BuildContext context, DisasterGuide guide) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => DisasterGuideScreen(guide: guide)),
    );
  }

  void _openContacts(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const EmergencyContactsScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appState = AppStateScope.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final score = appState.preparednessScore;
    final completedGuides = appState.completedGuides.length;
    final totalGuides = DisastersData.guides.length;
    final completedTopics = appState.completedTopics.length;
    final totalTopics = LearningData.topics.length;
    final totalChecklist = appState.allChecklistItemsCount();
    final checkedCount = appState.checkedItems.length;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 16,
        title: Row(
          children: [
            const ShelterSafeLogo(size: 36, showBorder: false),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Hello, ${appState.displayName}',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.2,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_rounded,
                        size: 12,
                        color: AppColors.primary,
                      ),
                      const SizedBox(width: 3),
                      Flexible(
                        child: Text(
                          appState.selectedRegion,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: isDark
                                ? AppColors.darkTextSecondary
                                : AppColors.lightTextSecondary,
                            fontWeight: FontWeight.w600,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: isDark ? 'Light mode' : 'Dark mode',
            onPressed: appState.toggleThemeMode,
            icon: Icon(
              isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
            ),
          ),
          IconButton(
            tooltip: appState.isGuest ? 'Sign in' : 'Account menu',
            onPressed: () => _showAccountSheet(context, appState),
            icon: CircleAvatar(
              radius: 16,
              backgroundColor: AppColors.primary.withValues(alpha: 0.14),
              child: Icon(
                appState.isGuest ? Icons.person_outline_rounded : Icons.person_rounded,
                size: 19,
                color: AppColors.primary,
              ),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: ResponsiveContainer(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // SOS Quick Call Strip
                _SosQuickBar(
                  onCall112: () => EmergencyActions.dialNumber(context, '112'),
                  onOpenDirectory: () => _openContacts(context),
                ),
                const SizedBox(height: 16),

                // Preparedness Hero Banner
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [AppColors.primary, AppColors.primaryDark],
                    ),
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.25),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 9,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.18),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Text(
                                'SAFETY READINESS',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 0.8,
                                ),
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              score >= 80
                                  ? 'Well Prepared!'
                                  : score >= 40
                                      ? 'Good Progress'
                                      : 'Start Your Plan',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.4,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              '$completedGuides/$totalGuides guides • $completedTopics/$totalTopics lessons • $checkedCount/$totalChecklist kit items',
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.88),
                                fontSize: 12.5,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 14),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                _HeroMiniButton(
                                  label: 'Shelter Info',
                                  icon: Icons.home_work_rounded,
                                  onTap: () => _openShelterInfo(context),
                                ),
                                _HeroMiniButton(
                                  label: 'Take Quiz',
                                  icon: Icons.quiz_rounded,
                                  onTap: () => onNavigateTab(3),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 14),
                      PreparednessRing(score: score, size: 84),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Quick Actions Row
                const SectionHeader(title: 'Quick Access'),
                const SizedBox(height: 10),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final crossAxisCount = constraints.maxWidth > 620 ? 4 : 2;
                    return GridView.count(
                      crossAxisCount: crossAxisCount,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      childAspectRatio: constraints.maxWidth > 620 ? 1.5 : 1.75,
                      children: [
                        _QuickTile(
                          title: 'Shelter Info',
                          subtitle: 'Types & facilities',
                          icon: Icons.home_work_rounded,
                          color: AppColors.primary,
                          onTap: () => _openShelterInfo(context),
                        ),
                        _QuickTile(
                          title: 'Checklists',
                          subtitle: '$checkedCount/$totalChecklist packed',
                          icon: Icons.checklist_rounded,
                          color: AppColors.success,
                          onTap: () => onNavigateTab(4),
                        ),
                        _QuickTile(
                          title: 'Learn Hub',
                          subtitle: '$completedTopics/$totalTopics complete',
                          icon: Icons.menu_book_rounded,
                          color: AppColors.cyclone,
                          onTap: () => onNavigateTab(2),
                        ),
                        _QuickTile(
                          title: 'Helplines',
                          subtitle: 'Verified numbers',
                          icon: Icons.call_rounded,
                          color: AppColors.emergency,
                          onTap: () => _openContacts(context),
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 22),

                // Disaster Safety Categories
                SectionHeader(
                  title: 'Disaster Safety Categories',
                  actionLabel: 'View all',
                  onAction: () => onNavigateTab(1),
                ),
                const SizedBox(height: 10),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final crossCount = constraints.maxWidth >= 680 ? 3 : 2;
                    return GridView.builder(
                      itemCount: DisastersData.guides.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: crossCount,
                        mainAxisSpacing: 12,
                        crossAxisSpacing: 12,
                        childAspectRatio: 1.18,
                      ),
                      itemBuilder: (context, i) {
                        final guide = DisastersData.guides[i];
                        final done = appState.isGuideCompleted(guide.id);
                        return _DisasterCategoryCard(
                          guide: guide,
                          completed: done,
                          onTap: () => _openGuide(context, guide),
                        );
                      },
                    );
                  },
                ),
                const SizedBox(height: 22),

                // Daily Safety Tip Card
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.warning.withValues(alpha: isDark ? 0.14 : 0.10),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: AppColors.warning.withValues(alpha: 0.30),
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppColors.warning.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.lightbulb_rounded,
                          color: AppColors.warning,
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Safety Reminder',
                              style: theme.textTheme.labelLarge?.copyWith(
                                color: AppColors.warning,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Pack at least 4 litres of drinking water per person per day in your 72-hour Go-Bag and keep photocopies of ID proofs inside a waterproof pouch.',
                              style: theme.textTheme.bodySmall?.copyWith(
                                height: 1.45,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Quiz Progress Summary Strip
                Card(
                  child: InkWell(
                    borderRadius: BorderRadius.circular(20),
                    onTap: () => onNavigateTab(3),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: AppColors.primary.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: const Icon(
                              Icons.emoji_events_rounded,
                              color: AppColors.primary,
                              size: 26,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  appState.quizAttempts.isEmpty
                                      ? 'Test Your Safety Knowledge'
                                      : 'Quiz Score History',
                                  style: theme.textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  appState.quizAttempts.isEmpty
                                      ? '36 interactive MCQs across shelters & 5 disasters.'
                                      : '${appState.quizAttempts.length} attempts • ${appState.totalCorrectAnswers} correct • ${appState.totalIncorrectAnswers} incorrect',
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: isDark
                                        ? AppColors.darkTextSecondary
                                        : AppColors.lightTextSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Icon(Icons.chevron_right_rounded),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showAccountSheet(BuildContext context, AppState appState) {
    final user = appState.currentUser;
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    radius: 24,
                    backgroundColor: AppColors.primary.withValues(alpha: 0.14),
                    child: Text(
                      appState.displayName.substring(0, 1).toUpperCase(),
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 18,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  title: Text(
                    user?.fullName ?? 'Guest Mode',
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                  subtitle: Text(
                    user?.email ?? 'Emergency access without sign-in',
                  ),
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.location_on_outlined),
                  title: const Text('Selected Region'),
                  subtitle: Text(appState.selectedRegion),
                ),
                ListTile(
                  leading: Icon(
                    user != null ? Icons.logout_rounded : Icons.login_rounded,
                    color: AppColors.emergency,
                  ),
                  title: Text(
                    user != null ? 'Sign Out' : 'Sign In / Register',
                    style: const TextStyle(
                      color: AppColors.emergency,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  onTap: () async {
                    Navigator.pop(ctx);
                    await appState.logout();
                    if (!context.mounted) return;
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(builder: (_) => const WelcomeScreen()),
                      (_) => false,
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _SosQuickBar extends StatelessWidget {
  final VoidCallback onCall112;
  final VoidCallback onOpenDirectory;

  const _SosQuickBar({
    required this.onCall112,
    required this.onOpenDirectory,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
      decoration: BoxDecoration(
        color: AppColors.emergency.withValues(alpha: isDark ? 0.16 : 0.09),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.emergency.withValues(alpha: 0.30),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.emergency,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.sos_rounded,
              color: Colors.white,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Emergency? Call 112',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 14,
                    color: AppColors.emergency,
                  ),
                ),
                Text(
                  'Police • Fire • Medical • Disaster',
                  style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: onOpenDirectory,
            style: TextButton.styleFrom(
              foregroundColor: AppColors.emergency,
              padding: const EdgeInsets.symmetric(horizontal: 8),
            ),
            child: const Text('All', style: TextStyle(fontWeight: FontWeight.w700)),
          ),
          const SizedBox(width: 2),
          FilledButton(
            onPressed: onCall112,
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.emergency,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              minimumSize: Size.zero,
            ),
            child: const Text(
              'Call',
              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroMiniButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  const _HeroMiniButton({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white.withValues(alpha: 0.18),
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: Colors.white, size: 15),
              const SizedBox(width: 6),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuickTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _QuickTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: isDark ? 0.22 : 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 22),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 13.5,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 11.5,
                        color: isDark
                            ? AppColors.darkTextSecondary
                            : AppColors.lightTextSecondary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DisasterCategoryCard extends StatelessWidget {
  final DisasterGuide guide;
  final bool completed;
  final VoidCallback onTap;

  const _DisasterCategoryCard({
    required this.guide,
    required this.completed,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: guide.color.withValues(alpha: isDark ? 0.25 : 0.13),
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: Icon(guide.icon, color: guide.color, size: 24),
                  ),
                  if (completed)
                    const Icon(
                      Icons.check_circle_rounded,
                      color: AppColors.success,
                      size: 20,
                    )
                  else
                    Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 13,
                      color: isDark
                          ? AppColors.darkTextSecondary
                          : AppColors.lightTextSecondary,
                    ),
                ],
              ),
              const Spacer(),
              Text(
                guide.shortTitle,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.2,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                guide.alertLevel,
                style: TextStyle(
                  fontSize: 11.5,
                  color: guide.color,
                  fontWeight: FontWeight.w700,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
