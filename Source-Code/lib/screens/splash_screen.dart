import 'dart:async';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../core/theme/app_colors.dart';
import '../widgets/scorely_logo.dart';

/// Animated brand splash screen displayed on app launch.
class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
    required this.nextScreen,
    this.duration = const Duration(milliseconds: 2400),
  });

  final Widget nextScreen;
  final Duration duration;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _logoScale;
  late final Animation<double> _logoFade;
  late final Animation<double> _textFade;
  late final Animation<Offset> _textSlide;
  Timer? _navigationTimer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );

    _logoScale = Tween<double>(begin: 0.78, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.65, curve: Curves.easeOutBack),
      ),
    );

    _logoFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.5, curve: Curves.easeOut),
      ),
    );

    _textFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.35, 1.0, curve: Curves.easeOut),
      ),
    );

    _textSlide = Tween<Offset>(
      begin: const Offset(0, 0.25),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.35, 1.0, curve: Curves.easeOutCubic),
      ),
    );

    _controller.forward();
    _navigationTimer = Timer(widget.duration, _goToNext);
  }

  void _goToNext() {
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 500),
        pageBuilder: (context, animation, secondaryAnimation) =>
            widget.nextScreen,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: CurvedAnimation(
              parent: animation,
              curve: Curves.easeInOut,
            ),
            child: child,
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    _navigationTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final backgroundGradient = isDark
        ? const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.darkSurface,
              AppColors.darkBackground,
              Color(0xFF140E0B),
            ],
          )
        : const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.creamCard,
              AppColors.cream,
              AppColors.creamContainer,
            ],
          );

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(gradient: backgroundGradient),
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Subtle traditional kolam-inspired geometric background rings
            Positioned.fill(
              child: CustomPaint(
                painter: _HeritagePatternPainter(
                  primaryColor: colorScheme.primary
                      .withValues(alpha: isDark ? 0.12 : 0.10),
                  secondaryColor: colorScheme.secondary
                      .withValues(alpha: isDark ? 0.12 : 0.09),
                  tertiaryColor: colorScheme.tertiary
                      .withValues(alpha: isDark ? 0.14 : 0.09),
                ),
              ),
            ),
            // Top accent ribbon in brand colors
            const Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: _BrandAccentBar(),
            ),
            // Main centered content
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Column(
                  children: [
                    const Spacer(flex: 3),
                    FadeTransition(
                      opacity: _logoFade,
                      child: ScaleTransition(
                        scale: _logoScale,
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isDark
                                ? AppColors.darkSurfaceContainer
                                : AppColors.creamCard,
                            border: Border.all(
                              color: colorScheme.primary.withValues(alpha: 0.45),
                              width: 2.5,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: colorScheme.primary
                                    .withValues(alpha: isDark ? 0.25 : 0.18),
                                blurRadius: 32,
                                spreadRadius: 4,
                              ),
                              BoxShadow(
                                color: AppColors.brownDark
                                    .withValues(alpha: isDark ? 0.45 : 0.12),
                                blurRadius: 16,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: ClipOval(
                            child: ScorelyLogo(
                              size: 164,
                              borderRadius: BorderRadius.circular(82),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),
                    FadeTransition(
                      opacity: _textFade,
                      child: SlideTransition(
                        position: _textSlide,
                        child: Column(
                          children: [
                            Text(
                              AppConstants.appName,
                              style: textTheme.displayMedium?.copyWith(
                                color: isDark
                                    ? AppColors.cream
                                    : AppColors.brownDark,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 6,
                              ),
                            ),
                            const SizedBox(height: 14),
                            _OrnamentalDivider(
                              lineColor:
                                  colorScheme.tertiary.withValues(alpha: 0.45),
                              diamondColor: colorScheme.primary,
                              dotColor: colorScheme.secondary,
                            ),
                            const SizedBox(height: 14),
                            Text(
                              AppConstants.appTagline,
                              textAlign: TextAlign.center,
                              style: textTheme.titleMedium?.copyWith(
                                color: colorScheme.secondary,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 1.8,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const Spacer(flex: 3),
                    FadeTransition(
                      opacity: _textFade,
                      child: Column(
                        children: [
                          SizedBox(
                            width: 120,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(99),
                              child: LinearProgressIndicator(
                                minHeight: 4,
                                backgroundColor: colorScheme.outlineVariant
                                    .withValues(alpha: 0.55),
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  colorScheme.primary,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Traditional Indian Games',
                            style: textTheme.labelMedium?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                              letterSpacing: 1.2,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BrandAccentBar extends StatelessWidget {
  const _BrandAccentBar();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 5,
      child: Row(
        children: [
          Expanded(child: Container(color: AppColors.orange)),
          Expanded(child: Container(color: AppColors.green)),
          Expanded(child: Container(color: AppColors.brown)),
        ],
      ),
    );
  }
}

class _OrnamentalDivider extends StatelessWidget {
  const _OrnamentalDivider({
    required this.lineColor,
    required this.diamondColor,
    required this.dotColor,
  });

  final Color lineColor;
  final Color diamondColor;
  final Color dotColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: .min,
      children: [
        Container(width: 44, height: 1.5, color: lineColor),
        const SizedBox(width: 8),
        Container(
          width: 6,
          height: 6,
          decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        Transform.rotate(
          angle: math.pi / 4,
          child: Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              color: diamondColor,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Container(
          width: 6,
          height: 6,
          decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        Container(width: 44, height: 1.5, color: lineColor),
      ],
    );
  }
}

class _HeritagePatternPainter extends CustomPainter {
  _HeritagePatternPainter({
    required this.primaryColor,
    required this.secondaryColor,
    required this.tertiaryColor,
  });

  final Color primaryColor;
  final Color secondaryColor;
  final Color tertiaryColor;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * 0.43);
    final maxRadius = math.max(size.width, size.height) * 0.56;

    final ringPaint1 = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..color = primaryColor;

    final ringPaint2 = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..color = secondaryColor;

    final dotPaint = Paint()
      ..style = PaintingStyle.fill
      ..color = tertiaryColor;

    // Concentric subtle mandala rings
    canvas.drawCircle(center, maxRadius * 0.42, ringPaint1);
    canvas.drawCircle(center, maxRadius * 0.56, ringPaint2);
    canvas.drawCircle(center, maxRadius * 0.72, ringPaint1);

    // Subtle kolam dots along the middle ring
    const dotCount = 24;
    final dotRadius = maxRadius * 0.49;
    for (var i = 0; i < dotCount; i++) {
      final angle = (2 * math.pi / dotCount) * i;
      final offset = Offset(
        center.dx + dotRadius * math.cos(angle),
        center.dy + dotRadius * math.sin(angle),
      );
      canvas.drawCircle(offset, i.isEven ? 3.2 : 1.8, dotPaint);
    }

    // Corner petal arcs inspired by traditional rangoli frames
    final cornerArcPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..color = secondaryColor;

    final corners = [
      Offset.zero,
      Offset(size.width, 0),
      Offset(0, size.height),
      Offset(size.width, size.height),
    ];

    for (final corner in corners) {
      canvas.drawCircle(corner, 72, cornerArcPaint);
      canvas.drawCircle(corner, 108, ringPaint1);
    }
  }

  @override
  bool shouldRepaint(covariant _HeritagePatternPainter oldDelegate) {
    return oldDelegate.primaryColor != primaryColor ||
        oldDelegate.secondaryColor != secondaryColor ||
        oldDelegate.tertiaryColor != tertiaryColor;
  }
}
