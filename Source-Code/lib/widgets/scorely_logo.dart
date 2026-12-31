import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';

/// Displays the official SCORELY traditional Indian games emblem.
class ScorelyLogo extends StatelessWidget {
  const ScorelyLogo({
    super.key,
    this.size = 48,
    this.borderRadius,
  });

  final double size;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    final radius = borderRadius ?? BorderRadius.circular(size * 0.24);

    return ClipRRect(
      borderRadius: radius,
      child: Image.asset(
        AppConstants.logoAssetPath,
        width: size,
        height: size,
        fit: BoxFit.cover,
        semanticLabel: '${AppConstants.appName} logo',
      ),
    );
  }
}
