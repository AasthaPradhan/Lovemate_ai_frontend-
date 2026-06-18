import 'dart:math' as math;
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:lovemate_ai/widgets/particle_engine.dart';

class GoalDetailsScreen extends StatefulWidget {
  const GoalDetailsScreen({super.key});

  @override
  State<GoalDetailsScreen> createState() => _GoalDetailsScreenState();
}

class _GoalDetailsScreenState extends State<GoalDetailsScreen> with TickerProviderStateMixin {
  late AnimationController _waveController;
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _waveController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _waveController.dispose();
    _pulseController.dispose();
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
                        _buildGoalHero(),
                        const SizedBox(height: 40),
                        _buildMilestoneSection(),
                        const SizedBox(height: 40),
                        _buildActionButtons(),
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
            'GOAL TRACKER',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              letterSpacing: 3,
              fontSize: 14,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.edit_outlined, color: Colors.white70),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildGoalHero() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Text(
          "🚗",
          style: TextStyle(fontSize: 64),
        ),
        const SizedBox(height: 10),
        const Text(
          "Buy a Car",
          style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w900),
        ),
        Text(
          "Target: ₹15,00,000",
          style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 16),
        ),
        const SizedBox(height: 40),
        _buildLiquidProgressBar(),
        const SizedBox(height: 20),
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("₹9,75,000 Saved", style: TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.bold)),
            Text("65%", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 18)),
          ],
        ),
      ],
    );
  }

  Widget _buildLiquidProgressBar() {
    return Container(
      height: 60,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: Stack(
          children: [
            AnimatedBuilder(
              animation: _waveController,
              builder: (context, child) {
                return CustomPaint(
                  size: Size.infinite,
                  painter: LiquidWavePainter(
                    waveValue: _waveController.value,
                    progress: 0.65,
                    color: Colors.greenAccent,
                  ),
                );
              },
            ),
            // Milestone Nodes
            _buildMilestoneNode(0.3, "Test Drive", true),
            _buildMilestoneNode(0.5, "Booking", true),
            _buildMilestoneNode(0.8, "Insurance", false),
          ],
        ),
      ),
    );
  }

  Widget _buildMilestoneNode(double progress, String label, bool isAchieved) {
    return Positioned(
      left: (MediaQuery.of(context).size.width - 48) * progress,
      top: 0,
      bottom: 0,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isAchieved ? Colors.white : Colors.white24,
              boxShadow: isAchieved
                  ? [BoxShadow(color: Colors.white.withOpacity(0.5), blurRadius: 10)]
                  : [],
            ),
            child: isAchieved ? const Icon(Icons.check, size: 8, color: Colors.green) : null,
          ),
        ],
      ),
    );
  }

  Widget _buildMilestoneSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "MILESTONES",
          style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold, letterSpacing: 1.5, fontSize: 12),
        ),
        const SizedBox(height: 20),
        _buildMilestoneItem("Finalize Model", "Done", true, Colors.greenAccent),
        _buildMilestoneItem("Test Drive", "Done", true, Colors.greenAccent),
        _buildMilestoneItem("Booking Amount", "Done", true, Colors.greenAccent),
        _buildMilestoneItem("Full Payment", "₹5,25,000 Left", false, Colors.white24),
      ],
    );
  }

  Widget _buildMilestoneItem(String title, String status, bool isDone, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color.withOpacity(0.1),
            ),
            child: Icon(
              isDone ? Icons.check_circle : Icons.radio_button_unchecked,
              color: isDone ? color : Colors.white24,
              size: 20,
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                color: isDone ? Colors.white : Colors.white38,
                fontWeight: isDone ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
          Text(
            status,
            style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 60,
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Colors.green, Color(0xFF00C853)]),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(color: Colors.green.withOpacity(0.3), blurRadius: 15, offset: const Offset(0, 8)),
              ],
            ),
            child: const Center(
              child: Text(
                "ADD SAVINGS",
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, letterSpacing: 1),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class LiquidWavePainter extends CustomPainter {
  final double waveValue;
  final double progress;
  final Color color;

  LiquidWavePainter({required this.waveValue, required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = LinearGradient(
        colors: [color, color.withOpacity(0.6)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    final path = Path();
    final yOffset = size.height * (1 - progress);
    
    path.moveTo(0, size.height);
    path.lineTo(0, yOffset);

    for (double x = 0; x <= size.width; x++) {
      final y = yOffset + math.sin((x / size.width * 2 * math.pi) + (waveValue * 2 * math.pi)) * 5;
      path.lineTo(x, y);
    }

    path.lineTo(size.width, size.height);
    path.close();

    // Rotate the whole path 90 degrees conceptually to make it horizontal
    // but here we just draw it from left to right. 
    // Wait, the request said horizontal bar with liquid wave.
    
    final horizontalPath = Path();
    final xLimit = size.width * progress;
    horizontalPath.moveTo(0, 0);
    horizontalPath.lineTo(xLimit, 0);
    
    for (double y = 0; y <= size.height; y++) {
      final x = xLimit + math.sin((y / size.height * 2 * math.pi) + (waveValue * 2 * math.pi)) * 3;
      horizontalPath.lineTo(x, y);
    }
    
    horizontalPath.lineTo(0, size.height);
    horizontalPath.close();

    canvas.drawPath(horizontalPath, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
