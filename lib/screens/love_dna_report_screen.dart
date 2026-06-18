import 'dart:math' as math;
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:lovemate_ai/widgets/particle_engine.dart';

class LoveDNAReportScreen extends StatefulWidget {
  const LoveDNAReportScreen({super.key});

  @override
  State<LoveDNAReportScreen> createState() => _LoveDNAReportScreenState();
}

class _LoveDNAReportScreenState extends State<LoveDNAReportScreen> with TickerProviderStateMixin {
  late AnimationController _dnaController;

  @override
  void initState() {
    super.initState();
    _dnaController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();
  }

  @override
  void dispose() {
    _dnaController.dispose();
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
                      children: [
                        const SizedBox(height: 30),
                        _buildDNABubble(),
                        const SizedBox(height: 40),
                        _buildPersonalityTitle(),
                        const SizedBox(height: 20),
                        _buildTraitBars(),
                        const SizedBox(height: 40),
                        _buildAIDescription(),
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
            'LOVE DNA REPORT',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, letterSpacing: 3, fontSize: 14),
          ),
          IconButton(
            icon: const Icon(Icons.share_outlined, color: Colors.cyanAccent),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildDNABubble() {
    return AnimatedBuilder(
      animation: _dnaController,
      builder: (context, child) {
        return Container(
          height: 180,
          width: 180,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(color: Colors.cyanAccent.withOpacity(0.1), blurRadius: 40, spreadRadius: 10),
            ],
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              CustomPaint(
                size: const Size(100, 150),
                painter: DNAHelixPainter(progress: _dnaController.value),
              ),
              ClipOval(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.cyanAccent.withOpacity(0.2)),
                      color: Colors.cyanAccent.withOpacity(0.05),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPersonalityTitle() {
    return Column(
      children: [
        const Text(
          "Romantic Introvert",
          style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 8),
        Text(
          "DNA Archetype #402",
          style: TextStyle(color: Colors.cyanAccent.withOpacity(0.7), fontWeight: FontWeight.bold, letterSpacing: 2, fontSize: 12),
        ),
      ],
    );
  }

  Widget _buildTraitBars() {
    return Container(
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.03),
        borderRadius: BorderRadius.circular(35),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        children: [
          _buildTraitRow("Affection", 0.85, Colors.pinkAccent),
          _buildTraitRow("Communication", 0.65, Colors.blueAccent),
          _buildTraitRow("Spontaneity", 0.40, Colors.orangeAccent),
          _buildTraitRow("Loyalty", 0.95, Colors.greenAccent),
        ],
      ),
    );
  }

  Widget _buildTraitRow(String label, double value, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold)),
              Text("${(value * 100).toInt()}%", style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w900)),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(5),
            child: LinearProgressIndicator(
              value: value,
              minHeight: 6,
              backgroundColor: Colors.white.withOpacity(0.05),
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAIDescription() {
    return Container(
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.cyanAccent.withOpacity(0.1), Colors.transparent],
        ),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.cyanAccent.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.auto_awesome, color: Colors.cyanAccent, size: 18),
              const SizedBox(width: 10),
              Text(
                "AI GENETIC SUMMARY",
                style: TextStyle(color: Colors.cyanAccent.withOpacity(0.8), fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 2),
              ),
            ],
          ),
          const SizedBox(height: 15),
          const Text(
            "Your Love DNA reveals a deeply reflective soul. You value meaningful connections over casual flings. You express love through acts of service and quality time, though you might struggle to articulate your feelings in high-pressure moments.",
            style: TextStyle(color: Colors.white70, fontSize: 14, height: 1.6, fontWeight: FontWeight.w300),
          ),
        ],
      ),
    );
  }
}

class DNAHelixPainter extends CustomPainter {
  final double progress;
  DNAHelixPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.cyanAccent
      ..strokeWidth = 2
      ..style = PaintingStyle.fill;

    for (int i = 0; i < 10; i++) {
      double y = (size.height / 10) * i;
      double offset = (i * 0.5) + (progress * 2 * math.pi);
      
      double x1 = (size.width / 2) + math.sin(offset) * 30;
      double x2 = (size.width / 2) - math.sin(offset) * 30;

      canvas.drawCircle(Offset(x1, y), 3, paint..color = Colors.cyanAccent);
      canvas.drawCircle(Offset(x2, y), 3, paint..color = Colors.blueAccent);
      
      canvas.drawLine(
        Offset(x1, y),
        Offset(x2, y),
        Paint()..color = Colors.white.withOpacity(0.1)..strokeWidth = 1,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
