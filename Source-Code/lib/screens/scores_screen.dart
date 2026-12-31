import 'package:material_ui/material_ui.dart';

import '../widgets/empty_state_view.dart';

class ScoresScreen extends StatelessWidget {
  const ScoresScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scores')),
      body: const EmptyStateView(
        icon: Icons.scoreboard_outlined,
        title: 'No scores yet',
        message: 'Score tracking features will be added in upcoming phases.',
      ),
    );
  }
}
