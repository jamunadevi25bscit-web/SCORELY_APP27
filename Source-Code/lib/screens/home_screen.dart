import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_icons.dart';
import '../core/theme/app_typography.dart';
import '../widgets/scorely_logo.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            ScorelyLogo(size: 36),
            SizedBox(width: 10),
            Text(AppConstants.appName),
          ],
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [colorScheme.primary, colorScheme.secondary],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              crossAxisAlignment: .center,
              children: [
                const ScorelyLogo(size: 72),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        'Welcome to ${AppConstants.appName}',
                        style: textTheme.headlineSmall?.copyWith(
                          color: AppColors.creamCard,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Celebrating traditional Indian games with a warm orange, green, brown, and cream Material 3 experience.',
                        style: textTheme.bodyMedium?.copyWith(
                          color: AppColors.cream.withValues(alpha: 0.94),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(
                    'Brand Palette',
                    style: textTheme.titleMedium,
                  ),
                  const SizedBox(height: 12),
                  const Row(
                    children: [
                      Expanded(
                        child: _ColorSwatchTile(
                          label: 'Orange',
                          hex: '#D96B1F',
                          color: AppColors.orange,
                        ),
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: _ColorSwatchTile(
                          label: 'Green',
                          hex: '#2E6F40',
                          color: AppColors.green,
                        ),
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: _ColorSwatchTile(
                          label: 'Brown',
                          hex: '#5C3D2E',
                          color: AppColors.brown,
                        ),
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: _ColorSwatchTile(
                          label: 'Cream',
                          hex: '#FAF3E0',
                          color: AppColors.cream,
                          bordered: true,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(
                    'Configured Foundations',
                    style: textTheme.titleMedium,
                  ),
                  const SizedBox(height: 12),
                  const _SetupRow(
                    icon: AppIcons.palette,
                    label: 'Material 3 Theme',
                    value: 'Light & Dark',
                  ),
                  const Divider(height: 16),
                  const _SetupRow(
                    icon: AppIcons.typography,
                    label: 'Typography',
                    value: '${AppTypography.displayFontFamily} / ${AppTypography.bodyFontFamily}',
                  ),
                  const Divider(height: 16),
                  const _SetupRow(
                    icon: AppIcons.icons,
                    label: 'Icon System',
                    value: 'Rounded Material',
                  ),
                  const Divider(height: 16),
                  const _SetupRow(
                    icon: AppIcons.layers,
                    label: 'State Management',
                    value: 'Provider',
                  ),
                  const Divider(height: 16),
                  const _SetupRow(
                    icon: AppIcons.storage,
                    label: 'Local Persistence',
                    value: 'SQLite & Prefs',
                  ),
                  const Divider(height: 16),
                  const _SetupRow(
                    icon: AppIcons.chart,
                    label: 'Charts & Analytics',
                    value: 'fl_chart',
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

class _ColorSwatchTile extends StatelessWidget {
  const _ColorSwatchTile({
    required this.label,
    required this.hex,
    required this.color,
    this.bordered = false,
  });

  final String label;
  final String hex;
  final Color color;
  final bool bordered;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      children: [
        Container(
          height: 44,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(12),
            border: bordered
                ? Border.all(color: colorScheme.outline)
                : null,
          ),
        ),
        const SizedBox(height: 6),
        Text(label, style: textTheme.labelMedium),
        Text(hex, style: textTheme.labelSmall),
      ],
    );
  }
}

class _SetupRow extends StatelessWidget {
  const _SetupRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: colorScheme.secondaryContainer,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 18, color: colorScheme.onSecondaryContainer),
        ),
        const SizedBox(width: 12),
        Expanded(child: Text(label, style: textTheme.bodyMedium)),
        Text(
          value,
          style: textTheme.labelMedium?.copyWith(
            color: colorScheme.tertiary,
          ),
        ),
      ],
    );
  }
}
