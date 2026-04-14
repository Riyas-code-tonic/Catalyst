import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/router/splash_provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _rotation;
  late Animation<double> _pulse;
  late Animation<double> _textFade;
  late Animation<double> _letterSpacing;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 6500),
    );

    _rotation = Tween<double>(begin: 0, end: 2 * math.pi).animate(
      CurvedAnimation(parent: _controller, curve: Curves.linear),
    );

    _pulse = Tween<double>(begin: 0, end: 1.5).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.75, curve: Curves.easeOutSine),
      ),
    );

    _textFade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.65, 0.9, curve: Curves.easeIn),
      ),
    );

    _letterSpacing = Tween<double>(begin: 32, end: 16).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.65, 1.0, curve: Curves.easeOutExpo),
      ),
    );

    _controller.forward().then((_) {
      if (mounted) {
        ProviderScope.containerOf(context)
            .read(splashDoneProvider.notifier)
            .setDone();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final backgroundColor =
        isDark ? const Color(0xFF0A0B1A) : const Color(0xFFFFFFFF);

    return Scaffold(
      backgroundColor: backgroundColor,
      body: Stack(
        children: [
          Positioned.fill(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return CustomPaint(
                  painter: _BoldCorePainter(
                    rotation: _rotation.value,
                    pulse: _pulse.value,
                    time: _controller.value,
                    isDark: isDark,
                  ),
                );
              },
            ),
          ),
          Align(
            alignment: const Alignment(0, 0.8),
            child: FadeTransition(
              opacity: _textFade,
              child: AnimatedBuilder(
                animation: _letterSpacing,
                builder: (context, child) {
                  return Text(
                    'CATALYST',
                    style: GoogleFonts.outfit(
                      fontSize: 34,
                      fontWeight: FontWeight.w800,
                      color: isDark ? Colors.white : Colors.black87,
                      letterSpacing: _letterSpacing.value,
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Data + Painter — unchanged from your original
// ─────────────────────────────────────────────

class _Node3D {
  final double x, y, z;
  final int level;
  _Node3D(this.x, this.y, this.z, this.level);
}

class _BoldCorePainter extends CustomPainter {
  _BoldCorePainter({
    required this.rotation,
    required this.pulse,
    required this.time,
    required this.isDark,
  });

  final double rotation;
  final double pulse;
  final double time;
  final bool isDark;

  final List<_Node3D> nodes = [
    _Node3D(0, 0, 0, 0),
    _Node3D(180, 80, -120, 1),
    _Node3D(-180, -80, 120, 1),
    _Node3D(100, -180, -80, 2),
    _Node3D(-100, 180, 80, 2),
    _Node3D(220, -50, 90, 2),
    _Node3D(-220, 50, -90, 2),
    _Node3D(70, 220, 140, 3),
    _Node3D(-70, -220, -140, 3),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final palette = [
      const Color(0xFFD20062),
      const Color(0xFFD6589F),
      const Color(0xFFD895DA),
      const Color(0xFFC4E4FF),
    ];

    final center = Offset(size.width / 2, size.height / 2);

    List<Offset> projected = [];
    List<double> scales = [];
    List<double> zBuffer = [];

    for (var node in nodes) {
      final breatheX = math.sin(time * 2 * math.pi + node.level) * 12;
      final breatheY = math.cos(time * 2 * math.pi + node.level) * 12;

      final cosRot = math.cos(rotation);
      final sinRot = math.sin(rotation);

      final rx = (node.x + breatheX) * cosRot - (node.z) * sinRot;
      final rz = (node.x + breatheX) * sinRot + (node.z) * cosRot;

      const tilt = 0.45;
      final cosT = math.cos(tilt);
      final sinT = math.sin(tilt);
      final finalY = (node.y + breatheY) * cosT - rz * sinT;
      final finalZ = (node.y + breatheY) * sinT + rz * cosT;

      final perspective = 600 / (600 + finalZ);
      projected.add(
          Offset(center.dx + rx * perspective, center.dy + finalY * perspective));
      scales.add(perspective);
      zBuffer.add(finalZ);
    }

    final linePaint = Paint()..style = PaintingStyle.stroke;

    for (int i = 0; i < nodes.length; i++) {
      for (int j = i + 1; j < nodes.length; j++) {
        if ((nodes[i].level - nodes[j].level).abs() == 1) {
          final p1 = projected[i];
          final p2 = projected[j];
          final level = math.max(nodes[i].level, nodes[j].level);

          final distanceProgress = level / 4.0;
          final isActivated = pulse > distanceProgress;

          final filamentBaseColor = palette[level];
          final opacity = isActivated ? 0.6 : 0.08;

          linePaint.color = filamentBaseColor.withOpacity(opacity);
          linePaint.strokeWidth = 1.8 * scales[i];

          if (zBuffer[i] > 100) {
            linePaint.maskFilter = const MaskFilter.blur(BlurStyle.normal, 2);
          } else {
            linePaint.maskFilter = null;
          }

          canvas.drawLine(p1, p2, linePaint);

          if (isActivated && pulse < distanceProgress + 0.3) {
            final flowProgress = (pulse - distanceProgress) / 0.3;
            final flowPos = Offset.lerp(p1, p2, flowProgress)!;
            final flowPaint = Paint()
              ..color = filamentBaseColor.withValues(alpha: 0.8)
              ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);
            canvas.drawCircle(flowPos, 4 * scales[i], flowPaint);
          }
        }
      }
    }

    for (int i = 0; i < nodes.length; i++) {
      final node = nodes[i];
      final pos = projected[i];
      final scale = scales[i];
      final finalZ = zBuffer[i];

      final nodeProgress = node.level / 3.0;
      final bloomProgress = math.min(
          1.0, math.max(0.0, (pulse - nodeProgress) / 0.25));
      final nodeColor = palette[node.level];

      if (bloomProgress > 0) {
        final focusBlur = math.max(0.0, (finalZ - 50) / 40.0);

        final glowPaint = Paint()
          ..color = nodeColor.withOpacity(isDark ? 0.5 : 0.25)
          ..maskFilter = MaskFilter.blur(
              BlurStyle.normal, (10 + focusBlur * 12) * scale);
        canvas.drawCircle(pos, 32 * bloomProgress * scale, glowPaint);

        final corePaint = Paint()
          ..color = nodeColor
          ..style = PaintingStyle.fill;

        if (focusBlur > 0.5) {
          corePaint.maskFilter =
              MaskFilter.blur(BlurStyle.normal, focusBlur * 2);
        }

        canvas.drawCircle(pos, 14 * bloomProgress * scale, corePaint);

        final reflectPaint = Paint()
          ..color = Colors.white.withOpacity(0.4 * bloomProgress);
        canvas.drawCircle(
            pos.translate(-4 * scale, -4 * scale), 4 * scale, reflectPaint);
      } else {
        final idlePaint = Paint()
          ..color = (isDark ? Colors.white24 : Colors.black12);
        canvas.drawCircle(pos, 4 * scale, idlePaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}