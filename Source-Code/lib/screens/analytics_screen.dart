import 'package:material_ui/material_ui.dart';

import '../widgets/empty_state_view.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Analytics')),
      body: const EmptyStateView(
        icon: Icons.insights_outlined,
        title: 'Analytics ready',
        message: 'Charts and performance summaries powered by fl_chart will appear here.',
      ),
    );
  }
}
