import 'dart:math' as math;
import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.black,
        body: Center(child: GlowingOrbAnimation()),
      ),
    );
  }
}

class GlowingOrbAnimation extends StatefulWidget {
  const GlowingOrbAnimation({super.key});

  @override
  GlowingOrbAnimationState createState() => GlowingOrbAnimationState();
}

class GlowingOrbAnimationState extends State<GlowingOrbAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 5),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomPaint(size: Size(300, 300), painter: OrbPainter(_controller));
  }
}

class OrbPainter extends CustomPainter {
  AnimationController controller;

  OrbPainter(this.controller) : super(repaint: controller);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width * 0.3;

    // Central animated circle
    final coreRadius =
        radius * 0.5 * (1 + 0.3 * math.sin(controller.value * 2 * math.pi));
    final corePaint =
        Paint()
          ..style = PaintingStyle.fill
          ..color = const Color.fromARGB(
            255,
            243,
            138,
            33,
          ).withValues(alpha: 0.8);
    canvas.drawCircle(center, coreRadius, corePaint);

    // Background waves
    final wavePaint =
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2
          ..color = Colors.white.withValues(alpha: 0.3);

    for (int i = 0; i < 5; i++) {
      final waveRadius = radius + i * 20;
      final waveOffset = math.sin(controller.value * 2 * math.pi + i) * 10;
      canvas.drawCircle(
        center,
        waveRadius + waveOffset,
        wavePaint
          ..color = const Color.fromARGB(
            255,
            243,
            138,
            33,
          ).withValues(alpha: 0.2 + i * 0.1),
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
