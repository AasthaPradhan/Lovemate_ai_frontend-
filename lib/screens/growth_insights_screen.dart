import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:lovemate_ai/widgets/particle_engine.dart';

class GrowthInsightsScreen extends StatefulWidget {
  const GrowthInsightsScreen({super.key});

  @override
  State<GrowthInsightsScreen> createState() => _GrowthInsightsScreenState();
}

class _GrowthInsightsScreenState extends State<GrowthInsightsScreen> with TickerProviderStateMixin {
  late AnimationController _chartController;

  @override
  void initState() {
    super.initState();
    _chartController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..forward();
  }

  @override
  void dispose() {
    _chartController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0916),
      body: Stack(
        children: [
          const DynamicParticleEngine(),
          _buildGradientBackground(),
          SafeArea(
            child: Column(
              children: [
                _buildHeader(),
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 20),
                        _buildGrowthChartCard(),
                        const SizedBox(height: 30),
                        _buildInsightSection("MONTHLY HIGHLIGHTS"),
                        const SizedBox(height: 20),
                        _buildHighlightItem("Communication peaked in Week 3", Icons.trending_up, Colors.cyanAccent),
                        _buildHighlightItem("Completed 12/15 Shared Goals", Icons.check_circle_outline, Colors.greenAccent),
                        _buildHighlightItem("Empathy score improved by 14%", Icons.favorite_outline, Colors.pinkAccent),
                        const SizedBox(height: 40),
                        _buildAIAnalysisBox(),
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

  Widget _buildGradientBackground() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF1A0B2E), Color(0xFF0F0916)],
        ),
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
            'GROWTH INSIGHTS',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              letterSpacing: 3,
              fontSize: 14,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.calendar_month_outlined, color: Colors.orangeAccent),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildGrowthChartCard() {
    return Container(
      height: 280,
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.03),
        borderRadius: BorderRadius.circular(35),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Relationship Momentum", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                  Text("Past 30 Days", style: TextStyle(color: Colors.white38, fontSize: 12)),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(color: Colors.greenAccent.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                child: const Text("+12%", style: TextStyle(color: Colors.greenAccent, fontSize: 10, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          const Spacer(),
          SizedBox(
            height: 150,
            width: double.infinity,
            child: AnimatedBuilder(
              animation: _chartController,
              builder: (context, child) {
                return CustomPaint(
                  painter: GrowthLinePainter(
                    progress: _chartController.value,
                    points: [0.3, 0.4, 0.35, 0.6, 0.55, 0.8, 0.9],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInsightSection(String title) {
    return Text(
      title,
      style: const TextStyle(color: Colors.white70, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 2),
    );
  }

  Widget _buildHighlightItem(String text, IconData icon, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.02),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.03)),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 15),
          Expanded(child: Text(text, style: const TextStyle(color: Colors.white70, fontSize: 14))),
        ],
      ),
    );
  }

  Widget _buildAIAnalysisBox() {
    return Container(
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.orangeAccent.withOpacity(0.05),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.orangeAccent.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.bolt, color: Colors.orangeAccent, size: 20),
              const SizedBox(width: 10),
              Text(
                "MONTHLY VERDICT",
                style: TextStyle(color: Colors.orangeAccent.withOpacity(0.8), fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 2),
              ),
            ],
          ),
          const SizedBox(height: 15),
          const Text(
            "This month was defined by 'Stabilization'. While conflict frequency decreased by 20%, the depth of conversations increased. You are moving from the 'Honeymoon' phase into a more 'Mature Attachment' phase successfully.",
            style: TextStyle(color: Colors.white70, fontSize: 14, height: 1.6, fontWeight: FontWeight.w300),
          ),
        ],
      ),
    );
  }
}

class GrowthLinePainter extends CustomPainter {
  final double progress;
  final List<double> points;

  GrowthLinePainter({required this.progress, required this.points});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.orangeAccent
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Colors.orangeAccent.withOpacity(0.2), Colors.transparent],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;

    final path = Path();
    final xStep = size.width / (points.length - 1);

    path.moveTo(0, size.height - (points[0] * size.height * progress));

    for (int i = 0; i < points.length - 1; i++) {
      final x1 = i * xStep;
      final y1 = size.height - (points[i] * size.height * progress);
      final x2 = (i + 1) * xStep;
      final y2 = size.height - (points[i + 1] * size.height * progress);

      final cx = x1 + (x2 - x1) / 2;
      path.cubicTo(cx, y1, cx, y2, x2, y2);
    }

    canvas.drawPath(path, paint);

    final fillPath = Path.from(path);
    fillPath.lineTo(size.width, size.height);
    fillPath.lineTo(0, size.height);
    fillPath.close();

    canvas.drawPath(fillPath, fillPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
