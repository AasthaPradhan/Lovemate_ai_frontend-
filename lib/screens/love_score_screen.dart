import 'dart:math' as math;
import 'dart:ui';
import 'package:flutter/material.dart';

class LoveScoreScreen extends StatefulWidget {
  const LoveScoreScreen({super.key});

  @override
  State<LoveScoreScreen> createState() => _LoveScoreScreenState();
}

class _LoveScoreScreenState extends State<LoveScoreScreen> with TickerProviderStateMixin {
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0916),
      body: Stack(
        children: [
          _buildCosmicBackground(),
          SafeArea(
            child: Column(
              children: [
                _buildAppBar(),
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      children: [
                        const SizedBox(height: 20),
                        _buildCosmicRing(),
                        const SizedBox(height: 50),
                        _buildPillarCards(),
                        const SizedBox(height: 40),
                        _buildAIActionPlan(),
                        const SizedBox(height: 100),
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

  Widget _buildCosmicBackground() {
    return Positioned.fill(
      child: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.center,
            radius: 1.5,
            colors: [
              Color(0xFF2A0B25), // Velvet Deep Plum
              Color(0xFF1A0B1A), // Deep Maroon
              Color(0xFF0F0916), // Charcoal Black
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white70, size: 20),
            onPressed: () => Navigator.pop(context),
          ),
          const Text(
            'THE JUDGMENT DAY',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              letterSpacing: 4,
              fontSize: 12,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.share_outlined, color: Colors.white70),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildCosmicRing() {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 0.89),
      duration: const Duration(milliseconds: 2500),
      curve: Curves.easeOutBack,
      builder: (context, value, child) {
        return Stack(
          alignment: Alignment.center,
          children: [
            // Outer Glows (Pink/Magenta & Platinum mix)
            Container(
              width: 260,
              height: 260,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.pinkAccent.withOpacity(0.15 * value),
                    blurRadius: 50,
                    spreadRadius: 10,
                  ),
                  BoxShadow(
                    color: Colors.white.withOpacity(0.05 * value),
                    blurRadius: 30,
                  ),
                ],
              ),
            ),
            // The Gauge Mesh
            CustomPaint(
              size: const Size(220, 220),
              painter: CosmicRingPainter(progress: value),
            ),
            // Center Content
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '${(value * 100).toInt()}%',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 68,
                    fontWeight: FontWeight.w200,
                    fontFamily: 'Georgia', // Elegant Serif
                    letterSpacing: -2,
                  ),
                ),
                AnimatedBuilder(
                  animation: _pulseController,
                  builder: (context, child) {
                    return Opacity(
                      opacity: 0.5 + (_pulseController.value * 0.5),
                      child: const Text(
                        'HIGH COSMIC ALIGNMENT',
                        style: TextStyle(
                          color: Colors.pinkAccent,
                          fontSize: 10,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 2,
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  Widget _buildPillarCards() {
    return Column(
      children: [
        _buildPillarCard(
          title: "Emotional Match",
          score: "Synced",
          progress: 0.85,
          color: Colors.redAccent, // Neon Crimson
          icon: Icons.favorite_rounded,
          insight: "Deep empathetic resonance. You both handle stress vulnerability similarly.",
        ),
        const SizedBox(height: 20),
        _buildPillarCard(
          title: "Lifestyle Match",
          score: "82% Synced",
          progress: 0.82,
          color: Colors.cyanAccent, // Neon Turquoise
          icon: Icons.bolt_rounded,
          insight: "82% Synced. Minor adjustments needed in weekend preferences.",
        ),
        const SizedBox(height: 20),
        _buildPillarCard(
          title: "Long-Term Match",
          score: "Elite Match",
          progress: 0.95,
          color: const Color(0xFFD4AF37), // Luxurious Soft Gold
          icon: Icons.auto_awesome_rounded,
          insight: "95% Elite Match. Core values and ambition directions are perfectly parallel.",
        ),
      ],
    );
  }

  Widget _buildPillarCard({
    required String title,
    required String score,
    required double progress,
    required Color color,
    required IconData icon,
    required String insight,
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
            border: Border.all(color: color.withOpacity(0.1)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(icon, color: color, size: 20),
                  const SizedBox(width: 12),
                  Text(
                    title,
                    style: const TextStyle(color: Colors.white70, fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  Text(
                    score,
                    style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w900),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 6,
                  backgroundColor: Colors.white.withOpacity(0.05),
                  valueColor: AlwaysStoppedAnimation<Color>(color),
                ),
              ),
              const SizedBox(height: 15),
              Text(
                insight,
                style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 11, height: 1.4),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAIActionPlan() {
    return Container(
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.purpleAccent.withOpacity(0.15), Colors.transparent],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.purpleAccent.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.psychology_outlined, color: Colors.purpleAccent, size: 24),
              SizedBox(width: 12),
              Text(
                "AI ANALYST STRATEGY",
                style: TextStyle(color: Colors.purpleAccent, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.5),
              ),
            ],
          ),
          const SizedBox(height: 15),
          const Text(
            "An 89% score indicates a rare, high-vibe connection. Your only minor blind spot is 'Communication Rhythm' during hectic work hours. Tap below to unlock a micro-mission to bridge this gap.",
            style: TextStyle(color: Colors.white70, fontSize: 13, height: 1.5, fontWeight: FontWeight.w300),
          ),
          const SizedBox(height: 25),
          GestureDetector(
            onTap: () {},
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 18),
              decoration: BoxDecoration(
                color: Colors.purpleAccent,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(color: Colors.purpleAccent.withOpacity(0.4), blurRadius: 20, offset: const Offset(0, 8)),
                ],
              ),
              child: const Center(
                child: Text(
                  "UNLOCK MICRO-MISSION",
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 12, letterSpacing: 1),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CosmicRingPainter extends CustomPainter {
  final double progress;

  CosmicRingPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    // 1. Background Ring
    final bgPaint = Paint()
      ..color = Colors.white.withOpacity(0.02)
      ..strokeWidth = 14
      ..style = PaintingStyle.stroke;
    canvas.drawCircle(center, radius, bgPaint);

    // 2. Multi-layered Glowing Progress
    final rect = Rect.fromCircle(center: center, radius: radius);
    final startAngle = -math.pi / 2;
    final sweepAngle = 2 * math.pi * progress;

    // Outer Glow
    final glowPaint = Paint()
      ..shader = const SweepGradient(
        colors: [Colors.pinkAccent, Colors.blueAccent, Colors.pinkAccent],
        stops: [0, 0.5, 1],
      ).createShader(rect)
      ..strokeWidth = 14
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10);

    canvas.drawArc(rect, startAngle, sweepAngle, false, glowPaint);

    // Solid Main Layer
    final mainPaint = Paint()
      ..shader = const LinearGradient(
        colors: [Colors.white, Colors.pinkAccent, Colors.blueAccent],
      ).createShader(rect)
      ..strokeWidth = 14
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(rect, startAngle, sweepAngle, false, mainPaint);

    // 3. Particle Waves (Floating Dots)
    final dotPaint = Paint()..color = Colors.white.withOpacity(0.7);
    for (int i = 0; i < 60; i++) {
      double angle = startAngle + (sweepAngle * (i / 60));
      double x = center.dx + radius * math.cos(angle);
      double y = center.dy + radius * math.sin(angle);
      if (i % 6 == 0) {
        canvas.drawCircle(Offset(x, y), 2, dotPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
