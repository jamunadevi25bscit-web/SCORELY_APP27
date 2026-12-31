import 'package:material_ui/material_ui.dart';

import '../core/theme/app_icons.dart';
import '../widgets/empty_state_view.dart';

class ScoresScreen extends StatelessWidget {
  const ScoresScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scores')),
      body: const EmptyStateView(
        icon: AppIcons.scores,
        title: 'No scores yet',
        message: 'Score tracking features will be added in upcoming phases.',
      ),
    );
  }
}
