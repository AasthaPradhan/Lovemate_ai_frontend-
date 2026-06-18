import 'dart:math' as math;
import 'package:flutter/material.dart';

class DynamicParticleEngine extends StatefulWidget {
  const DynamicParticleEngine({super.key});

  @override
  State<DynamicParticleEngine> createState() => _DynamicParticleEngineState();
}

class _DynamicParticleEngineState extends State<DynamicParticleEngine>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<Particle> _particles = List.generate(25, (index) => Particle());

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 10),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        for (var particle in _particles) {
          particle.update();
        }
        return CustomPaint(
          painter: ParticlePainter(_particles),
          child: Container(),
        );
      },
    );
  }
}

enum ParticleType { heart, star }

class Particle {
  double x = math.Random().nextDouble() * 500;
  double y = math.Random().nextDouble() * 1000;
  double speed = math.Random().nextDouble() * 0.4 + 0.2;
  double size = math.Random().nextDouble() * 8 + 2;
  double opacity = math.Random().nextDouble() * 0.4 + 0.1;
  ParticleType type = math.Random().nextBool() ? ParticleType.heart : ParticleType.star;

  void update() {
    y -= speed;
    if (y < -20) {
      y = 1000;
      x = math.Random().nextDouble() * 500;
    }
  }
}

class ParticlePainter extends CustomPainter {
  final List<Particle> particles;
  ParticlePainter(this.particles);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();
    for (var particle in particles) {
      paint.color = Colors.pinkAccent.withOpacity(particle.opacity);
      final offset = Offset(particle.x % size.width, particle.y % size.height);
      
      if (particle.type == ParticleType.heart) {
        _drawHeart(canvas, offset, particle.size, paint);
      } else {
        _drawStar(canvas, offset, particle.size, paint);
      }
    }
  }

  void _drawHeart(Canvas canvas, Offset center, double size, Paint paint) {
    Path path = Path();
    double width = size;
    double height = size;

    path.moveTo(center.dx, center.dy + height * 0.35);
    path.cubicTo(center.dx + width * 0.5, center.dy, center.dx + width, 
                 center.dy + height * 0.35, center.dx, center.dy + height);
    path.cubicTo(center.dx - width, center.dy + height * 0.35, center.dx - width * 0.5, 
                 center.dy, center.dx, center.dy + height * 0.35);

    canvas.drawPath(path, paint);
  }

  void _drawStar(Canvas canvas, Offset center, double size, Paint paint) {
    Path path = Path();
    int points = 5;
    double innerRadius = size / 2.5;
    double outerRadius = size;
    double angle = math.pi / points;

    for (int i = 0; i < 2 * points; i++) {
      double radius = i.isEven ? outerRadius : innerRadius;
      double x = center.dx + math.cos(i * angle - math.pi / 2) * radius;
      double y = center.dy + math.sin(i * angle - math.pi / 2) * radius;
      if (i == 0) path.moveTo(x, y); else path.lineTo(x, y);
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
