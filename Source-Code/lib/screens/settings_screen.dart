import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../core/constants/app_constants.dart';
import '../core/theme/app_icons.dart';
import '../providers/app_state_provider.dart';
import '../widgets/scorely_logo.dart';
import 'heritage_screen.dart';
import 'rules_screen.dart';
import 'scores_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Future<void> _confirmReset(BuildContext context) async {
    final appState = context.read<AppStateProvider>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Reset Local Progress?'),
        content: const Text(
          'This clears your saved favourite games and quiz performance history. Your theme preference stays intact.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Reset'),
          ),
        ],
      ),
    );

    if (confirmed == true && context.mounted) {
      await appState.resetLocalProgress();
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Favourites and quiz stats reset.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppStateProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(
                    'Appearance',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: SegmentedButton<ThemeMode>(
                      showSelectedIcon: false,
                      segments: const [
                        ButtonSegment(
                          value: ThemeMode.system,
                          icon: Icon(AppIcons.themeSystem, size: 16),
                          label: Text('System'),
                        ),
                        ButtonSegment(
                          value: ThemeMode.light,
                          icon: Icon(AppIcons.themeLight, size: 16),
                          label: Text('Light'),
                        ),
                        ButtonSegment(
                          value: ThemeMode.dark,
                          icon: Icon(AppIcons.themeDark, size: 16),
                          label: Text('Dark'),
                        ),
                      ],
                      selected: {appState.themeMode},
                      onSelectionChanged: (selection) {
                        appState.setThemeMode(selection.first);
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(AppIcons.rules),
                  title: const Text('Rules & Regulations'),
                  trailing: const Icon(AppIcons.arrowForward, size: 18),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const RulesScreen(),
                    ),
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(AppIcons.scoresSelected),
                  title: const Text('Scoring Guide'),
                  trailing: const Icon(AppIcons.arrowForward, size: 18),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const ScoresScreen(),
                    ),
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(AppIcons.heritage),
                  title: const Text('Cultural Heritage'),
                  trailing: const Icon(AppIcons.arrowForward, size: 18),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const HeritageScreen(),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Card(
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              leading: Icon(
                AppIcons.refresh,
                color: Theme.of(context).colorScheme.error,
              ),
              title: const Text('Reset Favourites & Quiz Stats'),
              subtitle: const Text('Clears locally stored progress'),
              onTap: () => _confirmReset(context),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              leading: const ScorelyLogo(size: 40),
              title: const Text(AppConstants.appName),
              subtitle: const Text(
                'Version ${AppConstants.appVersion} · ${AppConstants.appTagline}',
              ),
              trailing: const Icon(AppIcons.info),
              onTap: () => showAboutDialog(
                context: context,
                applicationName: AppConstants.appName,
                applicationVersion: AppConstants.appVersion,
                applicationIcon: const ScorelyLogo(size: 48),
                children: const [
                  Text(
                    '${AppConstants.appTagline}\n\nCelebrate, explore, learn, and score traditional Indian games offline.',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
