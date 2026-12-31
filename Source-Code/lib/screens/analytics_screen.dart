import 'package:material_ui/material_ui.dart';

import '../core/theme/app_icons.dart';
import '../widgets/empty_state_view.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Analytics')),
      body: const EmptyStateView(
        icon: AppIcons.analytics,
        title: 'Analytics ready',
        message: 'Charts and performance summaries powered by fl_chart will appear here.',
      ),
    );
  }
}
