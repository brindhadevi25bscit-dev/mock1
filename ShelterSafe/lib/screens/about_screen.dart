import 'package:flutter/material.dart';
import '../data/reference_data.dart';
import '../services/storage_service.dart';
import '../theme/app_theme.dart';
import '../utils/emergency_actions.dart';
import '../widgets/illustrations.dart';
import 'emergency_contacts_screen.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = AppStateScope.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('About ShelterSafe'),
      ),
      body: SafeArea(
        child: ResponsiveContainer(
          maxWidth: 740,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Brand Hero Card
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        const ShelterSafeLogo(size: 86, showBorder: false),
                        const SizedBox(height: 14),
                        Text(
                          'ShelterSafe',
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.4,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Version 1.0.0 • Offline-First Preparedness App',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: isDark
                                ? AppColors.darkTextSecondary
                                : AppColors.lightTextSecondary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'ShelterSafe helps individuals, students, and families stay prepared for natural and everyday emergencies with clear shelter information, disaster action guides, interactive quizzes, ready-to-pack checklists, and verified India emergency helplines.',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 18),

                // Key App Highlights
                const SectionHeader(title: 'Core Capabilities'),
                const SizedBox(height: 8),
                Card(
                  child: Column(
                    children: const [
                      ListTile(
                        leading: Icon(Icons.home_work_rounded,
                            color: AppColors.primary),
                        title: Text('Emergency Shelter Guide',
                            style: TextStyle(fontWeight: FontWeight.w700)),
                        subtitle: Text(
                            'Shelter types, basic facilities, kit guide & safety rules.'),
                      ),
                      Divider(height: 1),
                      ListTile(
                        leading: Icon(Icons.shield_rounded,
                            color: AppColors.flood),
                        title: Text('5 Before / During / After Guides',
                            style: TextStyle(fontWeight: FontWeight.w700)),
                        subtitle: Text(
                            'Flood, Earthquake, Cyclone, Fire, and Landslide safety.'),
                      ),
                      Divider(height: 1),
                      ListTile(
                        leading: Icon(Icons.quiz_rounded,
                            color: AppColors.warning),
                        title: Text('Interactive MCQ Quizzes',
                            style: TextStyle(fontWeight: FontWeight.w700)),
                        subtitle: Text(
                            '36 questions with instant feedback, review & score tracking.'),
                      ),
                      Divider(height: 1),
                      ListTile(
                        leading: Icon(Icons.offline_bolt_rounded,
                            color: AppColors.success),
                        title: Text('Private Local Progress Storage',
                            style: TextStyle(fontWeight: FontWeight.w700)),
                        subtitle: Text(
                            'All accounts, checklists & scores stay safely on your device.'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),

                // Theme Toggle Preference
                Card(
                  child: SwitchListTile(
                    secondary: Icon(
                      isDark
                          ? Icons.dark_mode_rounded
                          : Icons.light_mode_rounded,
                      color: AppColors.primary,
                    ),
                    title: const Text(
                      'Dark Mode',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: const Text('Easier on eyes during night outages'),
                    value: appState.isDarkMode,
                    onChanged: (_) => appState.toggleThemeMode(),
                  ),
                ),
                const SizedBox(height: 18),

                // Verified Official Sources
                const SectionHeader(title: 'Verified Public Safety Sources'),
                const SizedBox(height: 8),
                ...ReferenceData.verifiedSources.map(
                  (src) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Card(
                      child: ListTile(
                        leading: const Icon(
                          Icons.verified_rounded,
                          color: AppColors.success,
                        ),
                        title: Text(
                          src['name'] ?? '',
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 14,
                          ),
                        ),
                        subtitle: Text(
                          src['detail'] ?? '',
                          style: const TextStyle(fontSize: 12.5),
                        ),
                        trailing: IconButton(
                          tooltip: 'Open official portal',
                          icon: const Icon(Icons.open_in_new_rounded, size: 19),
                          onPressed: () => EmergencyActions.openWebUrl(
                            context,
                            src['url'] ?? '',
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 14),

                ElevatedButton.icon(
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const EmergencyContactsScreen(),
                    ),
                  ),
                  icon: const Icon(Icons.call_rounded),
                  label: const Text('View Verified Emergency Contacts'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.emergency,
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  'Disclaimer: ShelterSafe is an educational preparedness companion. Always follow live instructions issued by NDMA, IMD, NDRF, State/District Disaster Management Authorities, and local emergency responders.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 11.8,
                    height: 1.45,
                    color: isDark
                        ? AppColors.darkTextSecondary
                        : AppColors.lightTextSecondary,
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
