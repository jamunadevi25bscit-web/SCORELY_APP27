import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../core/theme/app_colors.dart';
import '../models/game_item.dart';

/// Renders 16:9 heritage artwork for a traditional Indian game.
/// Uses the bundled PNG illustration when available, or bespoke vector art
/// matching the exact SCORELY orange, green, brown, and cream palette.
class GameArtwork extends StatelessWidget {
  const GameArtwork({
    super.key,
    required this.game,
    this.aspectRatio = 16 / 9,
    this.height,
  });

  final GameItem game;
  final double aspectRatio;
  final double? height;

  @override
  Widget build(BuildContext context) {
    final child = game.imageAsset != null
        ? Image.asset(
            game.imageAsset!,
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
            semanticLabel: '${game.name} illustration',
            errorBuilder: (context, error, stackTrace) => CustomPaint(
              painter: _GameVectorPainter(gameId: game.id),
              child: const SizedBox.expand(),
            ),
          )
        : CustomPaint(
            painter: _GameVectorPainter(gameId: game.id),
            child: const SizedBox.expand(),
          );

    if (height != null) {
      return SizedBox(
        width: double.infinity,
        height: height,
        child: child,
      );
    }

    return AspectRatio(
      aspectRatio: aspectRatio,
      child: child,
    );
  }
}

class _GameVectorPainter extends CustomPainter {
  _GameVectorPainter({required this.gameId});

  final String gameId;

  @override
  void paint(Canvas canvas, Size size) {
    // Shared sunlit warm cream canvas
    final bgPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [AppColors.creamCard, AppColors.cream, AppColors.creamContainer],
      ).createShader(Offset.zero & size);
    canvas.drawRect(Offset.zero & size, bgPaint);

    _drawCornerFrames(canvas, size);

    switch (gameId) {
      case 'kho_kho':
        _paintKhoKho(canvas, size);
      case 'gilli_danda':
        _paintGilliDanda(canvas, size);
      case 'uriyadi':
        _paintUriyadi(canvas, size);
      case 'paramapadham':
        _paintParamapadham(canvas, size);
      case 'dayakattai':
        _paintDayakattai(canvas, size);
      case 'bambaram':
        _paintBambaram(canvas, size);
      default:
        _paintFallbackMotif(canvas, size);
    }
  }

  void _drawCornerFrames(Canvas canvas, Size size) {
    final borderPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..color = AppColors.brown.withValues(alpha: 0.22);

    const inset = 10.0;
    const len = 24.0;
    // Top-left
    canvas.drawLine(const Offset(inset, inset), const Offset(inset + len, inset), borderPaint);
    canvas.drawLine(const Offset(inset, inset), const Offset(inset, inset + len), borderPaint);
    // Top-right
    canvas.drawLine(Offset(size.width - inset, inset), Offset(size.width - inset - len, inset), borderPaint);
    canvas.drawLine(Offset(size.width - inset, inset), Offset(size.width - inset, inset + len), borderPaint);
    // Bottom-left
    canvas.drawLine(Offset(inset, size.height - inset), Offset(inset + len, size.height - inset), borderPaint);
    canvas.drawLine(Offset(inset, size.height - inset), Offset(inset, size.height - inset - len), borderPaint);
    // Bottom-right
    canvas.drawLine(Offset(size.width - inset, size.height - inset), Offset(size.width - inset - len, size.height - inset), borderPaint);
    canvas.drawLine(Offset(size.width - inset, size.height - inset), Offset(size.width - inset, size.height - inset - len), borderPaint);
  }

  void _paintKhoKho(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Ground band
    canvas.drawRect(
      Rect.fromLTWH(0, h * 0.56, w, h * 0.44),
      Paint()..color = AppColors.greenSoft,
    );

    // Central lane
    canvas.drawRect(
      Rect.fromLTWH(w * 0.14, h * 0.62, w * 0.72, h * 0.14),
      Paint()..color = AppColors.creamCard,
    );
    final laneLine = Paint()
      ..color = AppColors.brown
      ..strokeWidth = 2.5;
    canvas.drawLine(Offset(w * 0.14, h * 0.62), Offset(w * 0.86, h * 0.62), laneLine);
    canvas.drawLine(Offset(w * 0.14, h * 0.76), Offset(w * 0.86, h * 0.76), laneLine);

    // Two wooden poles
    final polePaint = Paint()..color = AppColors.brown;
    canvas.drawRRect(
      RRect.fromRectAndRadius(Rect.fromLTWH(w * 0.12, h * 0.32, 10, h * 0.48), const Radius.circular(5)),
      polePaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(Rect.fromLTWH(w * 0.86, h * 0.32, 10, h * 0.48), const Radius.circular(5)),
      polePaint,
    );

    // Alternating kneeling chaser tokens
    for (var i = 0; i < 6; i++) {
      final cx = w * (0.23 + i * 0.11);
      final cy = h * 0.69;
      final isEven = i.isEven;
      final color = isEven ? AppColors.green : AppColors.orange;
      canvas.drawCircle(Offset(cx, cy - 11), 8, Paint()..color = color);
      canvas.drawRRect(
        RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(cx, cy + 5), width: 18, height: 14), const Radius.circular(6)),
        Paint()..color = color,
      );
      // Alternating direction triangle
      final arrow = Path();
      if (isEven) {
        arrow.moveTo(cx, cy - 26);
        arrow.lineTo(cx - 5, cy - 20);
        arrow.lineTo(cx + 5, cy - 20);
      } else {
        arrow.moveTo(cx, cy + 20);
        arrow.lineTo(cx - 5, cy + 14);
        arrow.lineTo(cx + 5, cy + 14);
      }
      arrow.close();
      canvas.drawPath(arrow, Paint()..color = AppColors.brown.withValues(alpha: 0.7));
    }

    // Dynamic curved sprint ribbon
    final arcPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round
      ..color = AppColors.orange;
    final path = Path()
      ..moveTo(w * 0.16, h * 0.46)
      ..cubicTo(w * 0.35, h * 0.14, w * 0.64, h * 0.16, w * 0.82, h * 0.44);
    canvas.drawPath(path, arcPaint);

    // Runner badge
    canvas.drawCircle(Offset(w * 0.50, h * 0.24), 16, Paint()..color = AppColors.orange);
    canvas.drawCircle(Offset(w * 0.50, h * 0.24), 8, Paint()..color = AppColors.creamCard);
    final greenTrail = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..color = AppColors.green.withValues(alpha: 0.7);
    canvas.drawArc(
      Rect.fromCenter(center: Offset(w * 0.50, h * 0.48), width: w * 0.58, height: h * 0.58),
      math.pi * 1.12,
      math.pi * 0.76,
      false,
      greenTrail,
    );
  }

  void _paintGilliDanda(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Warm sunburst glow
    canvas.drawCircle(
      Offset(w * 0.52, h * 0.42),
      h * 0.38,
      Paint()..color = AppColors.orangeSoft.withValues(alpha: 0.75),
    );
    canvas.drawCircle(
      Offset(w * 0.52, h * 0.42),
      h * 0.25,
      Paint()..color = AppColors.orange.withValues(alpha: 0.18),
    );

    // Village ground hills
    final hillPath = Path()
      ..moveTo(0, h * 0.72)
      ..quadraticBezierTo(w * 0.3, h * 0.58, w * 0.62, h * 0.70)
      ..quadraticBezierTo(w * 0.84, h * 0.62, w, h * 0.72)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(hillPath, Paint()..color = AppColors.green);

    final dirtPath = Path()
      ..moveTo(0, h * 0.78)
      ..quadraticBezierTo(w * 0.5, h * 0.69, w, h * 0.80)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(dirtPath, Paint()..color = AppColors.brown);

    // Dashed parabolic flight trail
    final trailPaint = Paint()
      ..color = AppColors.orange
      ..strokeWidth = 3.5
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i < 8; i++) {
      final t = i / 8;
      final x = w * (0.28 + t * 0.46);
      final y = h * (0.64 - math.sin(t * math.pi) * 0.42);
      canvas.drawCircle(Offset(x, y), i.isEven ? 4 : 2.5, trailPaint);
    }

    // Danda (long wooden stick)
    canvas.save();
    canvas.translate(w * 0.30, h * 0.60);
    canvas.rotate(-0.62);
    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(-72, -8, 132, 16), const Radius.circular(8)),
      Paint()..color = AppColors.brown,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(28, -8, 22, 16), const Radius.circular(3)),
      Paint()..color = AppColors.orange,
    );
    canvas.restore();

    // Flying tapered Gilli peg
    canvas.save();
    canvas.translate(w * 0.72, h * 0.30);
    canvas.rotate(-0.42);
    final gilli = Path()
      ..moveTo(-36, 0)
      ..lineTo(-18, -9)
      ..lineTo(18, -9)
      ..lineTo(36, 0)
      ..lineTo(18, 9)
      ..lineTo(-18, 9)
      ..close();
    canvas.drawPath(gilli, Paint()..color = AppColors.orange);
    canvas.drawRect(const Rect.fromLTWH(-8, -9, 16, 18), Paint()..color = AppColors.creamCard);
    canvas.drawPath(
      gilli,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5
        ..color = AppColors.brown,
    );
    canvas.restore();
  }

  void _paintUriyadi(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Festive rope arch
    final ropePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..color = AppColors.brown;
    final arch = Path()
      ..moveTo(0, h * 0.14)
      ..quadraticBezierTo(w * 0.5, h * 0.30, w, h * 0.14);
    canvas.drawPath(arch, ropePaint);

    // Mango leaf toran along the arch
    for (var i = 1; i <= 9; i++) {
      final t = i / 10;
      final x = w * t;
      final y = (1 - t) * (1 - t) * (h * 0.14) + 2 * (1 - t) * t * (h * 0.30) + t * t * (h * 0.14);
      final leaf = Path()
        ..moveTo(x, y)
        ..quadraticBezierTo(x - 10, y + 18, x, y + 34)
        ..quadraticBezierTo(x + 10, y + 18, x, y)
        ..close();
      canvas.drawPath(
        leaf,
        Paint()..color = i.isEven ? AppColors.green : AppColors.orange.withValues(alpha: 0.85),
      );
    }

    // Hanging cord
    canvas.drawLine(Offset(w * 0.5, h * 0.22), Offset(w * 0.5, h * 0.42), ropePaint);

    // Festive terracotta pot
    final potCenter = Offset(w * 0.5, h * 0.58);
    canvas.drawCircle(potCenter, h * 0.20, Paint()..color = AppColors.orange);
    // Pot rim & neck
    canvas.drawRRect(
      RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(w * 0.5, h * 0.39), width: w * 0.15, height: 14), const Radius.circular(7)),
      Paint()..color = AppColors.brown,
    );
    // Decorative cream zig-zag stripe on pot
    final stripePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.5
      ..color = AppColors.creamCard;
    final zz = Path()..moveTo(w * 0.39, h * 0.58);
    for (var i = 0; i < 6; i++) {
      zz.lineTo(w * (0.39 + (i + 0.5) * 0.037), i.isEven ? h * 0.53 : h * 0.63);
    }
    canvas.drawPath(zz, stripePaint);

    // Motion burst arcs around pot
    final burstPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.5
      ..strokeCap = StrokeCap.round
      ..color = AppColors.green;
    canvas.drawArc(Rect.fromCircle(center: potCenter, radius: h * 0.29), -0.6, 1.0, false, burstPaint);
    canvas.drawArc(Rect.fromCircle(center: potCenter, radius: h * 0.29), math.pi - 0.4, 1.0, false, burstPaint);

    // Swinging wooden pole
    canvas.save();
    canvas.translate(w * 0.24, h * 0.84);
    canvas.rotate(-0.62);
    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(0, -7, 132, 14), const Radius.circular(7)),
      Paint()..color = AppColors.brown,
    );
    canvas.restore();
  }

  void _paintParamapadham(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final boardRect = Rect.fromCenter(center: Offset(w * 0.5, h * 0.5), width: w * 0.72, height: h * 0.78);
    canvas.drawRRect(
      RRect.fromRectAndRadius(boardRect, const Radius.circular(14)),
      Paint()..color = AppColors.creamCard,
    );

    // Checker heritage board grid (6x4)
    const cols = 6;
    const rows = 4;
    final cellW = boardRect.width / cols;
    final cellH = boardRect.height / rows;
    for (var r = 0; r < rows; r++) {
      for (var c = 0; c < cols; c++) {
        final rect = Rect.fromLTWH(boardRect.left + c * cellW, boardRect.top + r * cellH, cellW, cellH);
        final color = (r + c).isEven
            ? AppColors.orangeSoft.withValues(alpha: 0.75)
            : AppColors.greenSoft.withValues(alpha: 0.65);
        canvas.drawRect(rect, Paint()..color = color);
        canvas.drawRect(
          rect,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.2
            ..color = AppColors.brown.withValues(alpha: 0.25),
        );
      }
    }

    canvas.drawRRect(
      RRect.fromRectAndRadius(boardRect, const Radius.circular(14)),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4
        ..color = AppColors.brown,
    );

    // Ladder of virtue
    final ladderPaint = Paint()
      ..color = AppColors.brown
      ..strokeWidth = 4.5
      ..strokeCap = StrokeCap.round;
    final lx1 = boardRect.left + cellW * 1.1;
    final ly1 = boardRect.bottom - cellH * 0.4;
    final lx2 = boardRect.left + cellW * 2.5;
    final ly2 = boardRect.top + cellH * 0.45;
    canvas.drawLine(Offset(lx1 - 10, ly1), Offset(lx2 - 10, ly2), ladderPaint);
    canvas.drawLine(Offset(lx1 + 10, ly1), Offset(lx2 + 10, ly2), ladderPaint);
    for (var i = 1; i < 6; i++) {
      final t = i / 6;
      final rx = lx1 + (lx2 - lx1) * t;
      final ry = ly1 + (ly2 - ly1) * t;
      canvas.drawLine(Offset(rx - 10, ry), Offset(rx + 10, ry), ladderPaint..strokeWidth = 3.2);
    }

    // Stylized sinuous forest-green snake
    final snake = Path()
      ..moveTo(boardRect.right - cellW * 0.8, boardRect.top + cellH * 0.5)
      ..cubicTo(
        boardRect.right - cellW * 2.2,
        boardRect.top + cellH * 1.0,
        boardRect.right - cellW * 0.4,
        boardRect.top + cellH * 2.3,
        boardRect.right - cellW * 1.6,
        boardRect.bottom - cellH * 0.4,
      );
    canvas.drawPath(
      snake,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 11
        ..strokeCap = StrokeCap.round
        ..color = AppColors.green,
    );
    canvas.drawPath(
      snake,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5
        ..color = AppColors.creamCard.withValues(alpha: 0.7),
    );
    // Snake head
    canvas.drawCircle(
      Offset(boardRect.right - cellW * 0.8, boardRect.top + cellH * 0.5),
      9,
      Paint()..color = AppColors.green,
    );

    // Orange & brown playing pawns
    canvas.drawCircle(Offset(boardRect.left + cellW * 0.5, boardRect.bottom - cellH * 0.5), 11, Paint()..color = AppColors.orange);
    canvas.drawCircle(Offset(boardRect.left + cellW * 0.5, boardRect.bottom - cellH * 0.5), 5, Paint()..color = AppColors.creamCard);
    canvas.drawCircle(Offset(boardRect.left + cellW * 3.5, boardRect.top + cellH * 0.5), 10, Paint()..color = AppColors.brown);
  }

  void _paintDayakattai(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Cross-board cloth motif in background
    final crossPaint = Paint()..color = AppColors.greenSoft;
    canvas.drawRect(Rect.fromCenter(center: Offset(w * 0.5, h * 0.5), width: w * 0.24, height: h * 0.86), crossPaint);
    canvas.drawRect(Rect.fromCenter(center: Offset(w * 0.5, h * 0.5), width: w * 0.68, height: h * 0.34), crossPaint);

    // Cross-board outlines
    final strokePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..color = AppColors.green;
    canvas.drawRect(Rect.fromCenter(center: Offset(w * 0.5, h * 0.5), width: w * 0.24, height: h * 0.86), strokePaint);
    canvas.drawRect(Rect.fromCenter(center: Offset(w * 0.5, h * 0.5), width: w * 0.68, height: h * 0.34), strokePaint);

    // Center diamond home safe zone
    final diamond = Path()
      ..moveTo(w * 0.5, h * 0.34)
      ..lineTo(w * 0.60, h * 0.5)
      ..lineTo(w * 0.5, h * 0.66)
      ..lineTo(w * 0.40, h * 0.5)
      ..close();
    canvas.drawPath(diamond, Paint()..color = AppColors.creamCard);
    canvas.drawPath(diamond, strokePaint);

    // Twin rectangular brass daya dice
    _drawDayaDie(canvas, Offset(w * 0.42, h * 0.44), -0.35, 1);
    _drawDayaDie(canvas, Offset(w * 0.59, h * 0.54), 0.28, 3);

    // Carved wooden pawns
    canvas.drawCircle(Offset(w * 0.24, h * 0.50), 14, Paint()..color = AppColors.brown);
    canvas.drawCircle(Offset(w * 0.24, h * 0.50), 6, Paint()..color = AppColors.creamCard);
    canvas.drawCircle(Offset(w * 0.77, h * 0.50), 14, Paint()..color = AppColors.green);
    canvas.drawCircle(Offset(w * 0.77, h * 0.50), 6, Paint()..color = AppColors.creamCard);
  }

  void _drawDayaDie(Canvas canvas, Offset center, double angle, int pips) {
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(angle);
    final rect = RRect.fromRectAndRadius(const Rect.fromLTWH(-42, -16, 84, 32), const Radius.circular(8));
    canvas.drawRRect(rect, Paint()..color = AppColors.orange);
    canvas.drawRRect(
      rect,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5
        ..color = AppColors.brown,
    );
    final pipPaint = Paint()..color = AppColors.creamCard;
    if (pips == 1) {
      canvas.drawCircle(Offset.zero, 5, pipPaint);
    } else {
      canvas.drawCircle(const Offset(-22, 0), 4.5, pipPaint);
      canvas.drawCircle(Offset.zero, 4.5, pipPaint);
      canvas.drawCircle(const Offset(22, 0), 4.5, pipPaint);
    }
    canvas.restore();
  }

  void _paintBambaram(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final floorCenter = Offset(w * 0.5, h * 0.77);

    // Concentric spinning floor rings
    final ringPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..color = AppColors.green.withValues(alpha: 0.45);
    canvas.drawOval(Rect.fromCenter(center: floorCenter, width: w * 0.62, height: h * 0.24), ringPaint);
    canvas.drawOval(
      Rect.fromCenter(center: floorCenter, width: w * 0.40, height: h * 0.14),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5
        ..color = AppColors.orange.withValues(alpha: 0.55),
    );

    // Swooping coiled launch rope
    final rope = Path()
      ..moveTo(w * 0.16, h * 0.72)
      ..cubicTo(w * 0.28, h * 0.56, w * 0.24, h * 0.28, w * 0.44, h * 0.24);
    canvas.drawPath(
      rope,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4.5
        ..strokeCap = StrokeCap.round
        ..color = AppColors.brown.withValues(alpha: 0.65),
    );

    // Wooden spinning top (Bambaram)
    canvas.save();
    canvas.translate(w * 0.5, h * 0.46);
    canvas.rotate(0.14);

    // Metal tip
    final tip = Path()
      ..moveTo(-6, 50)
      ..lineTo(6, 50)
      ..lineTo(0, 72)
      ..close();
    canvas.drawPath(tip, Paint()..color = AppColors.brownDark);

    // Body silhouette
    final body = Path()
      ..moveTo(0, -56)
      ..cubicTo(52, -46, 56, 2, 0, 56)
      ..cubicTo(-56, 2, -52, -46, 0, -56)
      ..close();
    canvas.save();
    canvas.clipPath(body);
    canvas.drawRect(const Rect.fromLTWH(-60, -60, 120, 32), Paint()..color = AppColors.orange);
    canvas.drawRect(const Rect.fromLTWH(-60, -28, 120, 20), Paint()..color = AppColors.creamCard);
    canvas.drawRect(const Rect.fromLTWH(-60, -8, 120, 24), Paint()..color = AppColors.green);
    canvas.drawRect(const Rect.fromLTWH(-60, 16, 120, 44), Paint()..color = AppColors.brown);
    canvas.restore();

    canvas.drawPath(
      body,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..color = AppColors.brownDark,
    );

    // Top crown knob
    canvas.drawCircle(const Offset(0, -56), 8, Paint()..color = AppColors.brown);
    canvas.restore();

    // Motion swoosh arcs around spinning top
    final spinArc = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..color = AppColors.orange;
    canvas.drawArc(
      Rect.fromCenter(center: Offset(w * 0.5, h * 0.44), width: w * 0.46, height: h * 0.24),
      0.15,
      math.pi * 0.65,
      false,
      spinArc,
    );
    canvas.drawArc(
      Rect.fromCenter(center: Offset(w * 0.5, h * 0.44), width: w * 0.46, height: h * 0.24),
      math.pi + 0.15,
      math.pi * 0.65,
      false,
      spinArc,
    );
  }

  void _paintFallbackMotif(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    canvas.drawCircle(center, size.height * 0.28, Paint()..color = AppColors.orange);
    canvas.drawCircle(center, size.height * 0.18, Paint()..color = AppColors.green);
    canvas.drawCircle(center, size.height * 0.08, Paint()..color = AppColors.creamCard);
  }

  @override
  bool shouldRepaint(covariant _GameVectorPainter oldDelegate) =>
      oldDelegate.gameId != gameId;
}
