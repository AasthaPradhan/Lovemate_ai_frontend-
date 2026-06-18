import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:lovemate_ai/widgets/particle_engine.dart';

class RelationshipHealthScreen extends StatefulWidget {
  const RelationshipHealthScreen({super.key});

  @override
  State<RelationshipHealthScreen> createState() => _RelationshipHealthScreenState();
}

class _RelationshipHealthScreenState extends State<RelationshipHealthScreen> with TickerProviderStateMixin {
  late AnimationController _graphController;
  late Animation<double> _graphAnimation;

  @override
  void initState() {
    super.initState();
    _graphController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    _graphAnimation = CurvedAnimation(
      parent: _graphController,
      curve: Curves.easeOutQuart,
    );
    _graphController.forward();
  }

  @override
  void dispose() {
    _graphController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0916),
      body: Stack(
        children: [
          const DynamicParticleEngine(),
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFF2A0B25), // Velvet Plum
                  Color(0xFF0F0916), // Cosmic Black
                ],
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                _buildHeader(),
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      children: [
                        const SizedBox(height: 20),
                        _buildMainHealthChart(),
                        const SizedBox(height: 30),
                        _buildMetricCard(
                          title: "Trust consistency",
                          value: "94%",
                          color: const Color(0xFF00C853), // Deep Emerald Green
                          icon: Icons.shield_outlined,
                          description: "Stability & Transparency",
                          points: [0.7, 0.8, 0.75, 0.9, 0.85, 0.94],
                        ),
                        const SizedBox(height: 20),
                        _buildMetricCard(
                          title: "Communication Sync",
                          value: "82%",
                          color: const Color(0xFFFF00FF), // Cyber Pink
                          icon: Icons.bolt_outlined,
                          description: "Response Times & Sentiment",
                          points: [0.4, 0.6, 0.5, 0.8, 0.7, 0.82],
                        ),
                        const SizedBox(height: 20),
                        _buildMetricCard(
                          title: "Happiness Index",
                          value: "91%",
                          color: const Color(0xFFFFD700), // Soft Amber Gold
                          icon: Icons.auto_awesome_outlined,
                          description: "Mood Logs & Missions",
                          points: [0.6, 0.7, 0.85, 0.8, 0.9, 0.91],
                        ),
                        const SizedBox(height: 40),
                        _buildHealthVerdict(),
                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white70),
            onPressed: () => Navigator.pop(context),
          ),
          const Text(
            'ANALYTICS SUITE',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              letterSpacing: 3,
              fontSize: 14,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.insights, color: Colors.cyanAccent),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildMainHealthChart() {
    return Container(
      height: 250,
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.03),
        borderRadius: BorderRadius.circular(35),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "OVERALL RELATIONSHIP HEALTH",
            style: TextStyle(color: Colors.white54, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.5),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: AnimatedBuilder(
              animation: _graphAnimation,
              builder: (context, child) {
                return CustomPaint(
                  size: Size.infinite,
                  painter: CurvedAreaChartPainter(
                    animationProgress: _graphAnimation.value,
                    dataPoints: [0.6, 0.8, 0.5, 0.9, 0.7, 0.85, 0.91],
                    color: Colors.cyanAccent,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetricCard({
    required String title,
    required String value,
    required Color color,
    required IconData icon,
    required String description,
    required List<double> points,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(25),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.03),
            borderRadius: BorderRadius.circular(25),
            border: Border.all(color: color.withOpacity(0.15)),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(icon, color: color, size: 20),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        Text(description, style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 11)),
                      ],
                    ),
                  ),
                  Text(
                    value,
                    style: TextStyle(color: color, fontSize: 24, fontWeight: FontWeight.w200, fontFamily: 'Georgia'),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              SizedBox(
                height: 50,
                width: double.infinity,
                child: AnimatedBuilder(
                  animation: _graphAnimation,
                  builder: (context, child) {
                    return CustomPaint(
                      painter: MiniSparklinePainter(
                        animationProgress: _graphAnimation.value,
                        points: points,
                        color: color,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHealthVerdict() {
    return Container(
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.04),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.android_rounded, color: Colors.cyanAccent, size: 24),
              const SizedBox(width: 12),
              Text(
                "HEALTH ANALYST",
                style: TextStyle(
                  color: Colors.cyanAccent.withOpacity(0.8),
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.cyanAccent.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text("91% Score", style: TextStyle(color: Colors.cyanAccent, fontSize: 10, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Text(
            "Overall relationship health is in the 'Thriving Zone' (91%). Trust and Happiness are exceptionally high. A slight dip in Communication on weekdays is noticed—nothing to worry about, but a spontaneous mid-day appreciation text will keep the momentum flawless.",
            style: TextStyle(
              color: Colors.white70,
              fontSize: 13,
              height: 1.6,
              fontWeight: FontWeight.w300,
            ),
          ),
        ],
      ),
    );
  }
}

class CurvedAreaChartPainter extends CustomPainter {
  final double animationProgress;
  final List<double> dataPoints;
  final Color color;

  CurvedAreaChartPainter({required this.animationProgress, required this.dataPoints, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    if (dataPoints.isEmpty) return;

    final paint = Paint()
      ..color = color.withOpacity(0.8)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [color.withOpacity(0.3), Colors.transparent],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;

    final path = Path();
    final xStep = size.width / (dataPoints.length - 1);

    path.moveTo(0, size.height - (dataPoints[0] * size.height * animationProgress));

    for (int i = 0; i < dataPoints.length - 1; i++) {
      final x1 = i * xStep;
      final y1 = size.height - (dataPoints[i] * size.height * animationProgress);
      final x2 = (i + 1) * xStep;
      final y2 = size.height - (dataPoints[i + 1] * size.height * animationProgress);

      final controlPoint1 = Offset(x1 + (x2 - x1) / 2, y1);
      final controlPoint2 = Offset(x1 + (x2 - x1) / 2, y2);

      path.cubicTo(controlPoint1.dx, controlPoint1.dy, controlPoint2.dx, controlPoint2.dy, x2, y2);
    }

    // Draw background grid lines (optional but adds premium feel)
    final gridPaint = Paint()
      ..color = Colors.white.withOpacity(0.05)
      ..strokeWidth = 1;
    for (int i = 1; i < 4; i++) {
      double y = size.height * (i / 4);
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    canvas.drawPath(path, paint);

    // Close path for fill
    final fillPath = Path.from(path);
    fillPath.lineTo(size.width, size.height);
    fillPath.lineTo(0, size.height);
    fillPath.close();

    canvas.drawPath(fillPath, fillPaint);
    
    // Glowing end point
    final lastX = size.width;
    final lastY = size.height - (dataPoints.last * size.height * animationProgress);
    canvas.drawCircle(Offset(lastX, lastY), 4, Paint()..color = color);
    canvas.drawCircle(Offset(lastX, lastY), 10, Paint()..color = color.withOpacity(0.3)..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class MiniSparklinePainter extends CustomPainter {
  final double animationProgress;
  final List<double> points;
  final Color color;

  MiniSparklinePainter({required this.animationProgress, required this.points, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    if (points.isEmpty) return;

    final paint = Paint()
      ..color = color
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path();
    final xStep = size.width / (points.length - 1);

    path.moveTo(0, size.height - (points[0] * size.height * animationProgress));

    for (int i = 0; i < points.length - 1; i++) {
      final x1 = i * xStep;
      final y1 = size.height - (points[i] * size.height * animationProgress);
      final x2 = (i + 1) * xStep;
      final y2 = size.height - (points[i + 1] * size.height * animationProgress);

      final controlPoint1 = Offset(x1 + (x2 - x1) / 2, y1);
      final controlPoint2 = Offset(x1 + (x2 - x1) / 2, y2);

      path.cubicTo(controlPoint1.dx, controlPoint1.dy, controlPoint2.dx, controlPoint2.dy, x2, y2);
    }

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
