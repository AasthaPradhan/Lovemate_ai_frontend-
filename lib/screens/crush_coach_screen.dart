import 'dart:ui';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:lovemate_ai/widgets/particle_engine.dart';

class CrushCoachScreen extends StatefulWidget {
  const CrushCoachScreen({super.key});

  @override
  State<CrushCoachScreen> createState() => _CrushCoachScreenState();
}

class _CrushCoachScreenState extends State<CrushCoachScreen> with TickerProviderStateMixin {
  late AnimationController _gaugeController;
  late Animation<double> _gaugeAnimation;
  final TextEditingController _textController = TextEditingController();
  String _optimizedText = "";

  @override
  void initState() {
    super.initState();
    _gaugeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    );
    _gaugeAnimation = Tween<double>(begin: 0, end: 0.72).animate(
      CurvedAnimation(parent: _gaugeController, curve: Curves.easeOutBack),
    );
    _gaugeController.forward();
  }

  @override
  void dispose() {
    _gaugeController.dispose();
    _textController.dispose();
    super.dispose();
  }

  void _optimizeText() {
    if (_textController.text.isEmpty) return;
    setState(() {
      if (_textController.text.toLowerCase() == "hey") {
        _optimizedText = "Hey, how was your day? I saw that thing you posted, looked cool!";
      } else {
        _optimizedText = "AI Suggestion: ${_textController.text}... [Expanded and more engaging version]";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF09090F),
      body: Stack(
        children: [
          const DynamicParticleEngine(),
          _buildBackgroundGlow(),
          SafeArea(
            child: Column(
              children: [
                _buildHeader(),
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 20),
                        _buildInterestAnalyzer(),
                        const SizedBox(height: 30),
                        _buildSectionLabel("TEXT OPTIMIZER"),
                        const SizedBox(height: 15),
                        _buildTextOptimizer(),
                        const SizedBox(height: 30),
                        _buildSectionLabel("FIRST IMPRESSION COACH"),
                        const SizedBox(height: 15),
                        _buildFirstImpressionCards(),
                        const SizedBox(height: 30),
                        _buildSectionLabel("APPROACH STRATEGY"),
                        const SizedBox(height: 15),
                        _buildApproachStrategy(),
                        const SizedBox(height: 30),
                        _buildSectionLabel("CONVERSATION TOPICS"),
                        const SizedBox(height: 15),
                        _buildTopicSuggestions(),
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

  Widget _buildBackgroundGlow() {
    return Positioned(
      top: -100,
      right: -100,
      child: Container(
        width: 400,
        height: 400,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.blueAccent.withOpacity(0.05),
        ),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
          child: Container(color: Colors.transparent),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white70, size: 20),
            onPressed: () => Navigator.pop(context),
          ),
          const Text(
            'ATTRACTION STRATEGY',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              letterSpacing: 3,
              fontSize: 14,
            ),
          ),
          const SizedBox(width: 40),
        ],
      ),
    );
  }

  Widget _buildInterestAnalyzer() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.03),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.blueAccent.withOpacity(0.2)),
        gradient: LinearGradient(
          colors: [Colors.blueAccent.withOpacity(0.1), Colors.transparent],
          begin: Alignment.topLeft,
        ),
      ),
      child: Column(
        children: [
          const Text(
            "INTEREST ANALYZER",
            style: TextStyle(color: Colors.blueAccent, fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 2),
          ),
          const SizedBox(height: 20),
          Stack(
            alignment: Alignment.center,
            children: [
              AnimatedBuilder(
                animation: _gaugeAnimation,
                builder: (context, child) {
                  return CustomPaint(
                    size: const Size(180, 100),
                    painter: GaugePainter(value: _gaugeAnimation.value, color: Colors.blueAccent),
                  );
                },
              ),
              Column(
                children: [
                  const SizedBox(height: 30),
                  AnimatedBuilder(
                    animation: _gaugeAnimation,
                    builder: (context, child) => Text(
                      "${(_gaugeAnimation.value * 100).toInt()}%",
                      style: const TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.w900),
                    ),
                  ),
                  const Text("Likely Interest", style: TextStyle(color: Colors.white38, fontSize: 10, fontWeight: FontWeight.bold)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionLabel(String text) {
    return Text(
      text,
      style: const TextStyle(color: Colors.white54, fontSize: 11, fontWeight: FontWeight.w900, letterSpacing: 2),
    );
  }

  Widget _buildTextOptimizer() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.04),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: _textController,
            style: const TextStyle(color: Colors.white, fontSize: 14),
            decoration: InputDecoration(
              hintText: "Type your message (e.g. 'Hey')",
              hintStyle: TextStyle(color: Colors.white.withOpacity(0.2)),
              filled: true,
              fillColor: Colors.white.withOpacity(0.02),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
              contentPadding: const EdgeInsets.all(15),
            ),
          ),
          const SizedBox(height: 15),
          GestureDetector(
            onTap: _optimizeText,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 15),
              decoration: BoxDecoration(
                color: Colors.cyanAccent,
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Center(
                child: Text("OPTIMIZE TEXT", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 13)),
              ),
            ),
          ),
          if (_optimizedText.isNotEmpty) ...[
            const SizedBox(height: 20),
            const Text("AI BETTER VERSION", style: TextStyle(color: Colors.cyanAccent, fontSize: 10, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(15),
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.cyanAccent.withOpacity(0.05),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.cyanAccent.withOpacity(0.2)),
              ),
              child: Text(_optimizedText, style: const TextStyle(color: Colors.white, fontSize: 14, height: 1.4)),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildFirstImpressionCards() {
    return Column(
      children: [
        _buildCoachCard("Profile Optimization", "Use high-quality photos and an engaging bio.", Icons.account_circle_rounded, Colors.purpleAccent),
        const SizedBox(height: 12),
        _buildCoachCard("Confidence Booster", "Techniques to feel more natural and bold.", Icons.bolt_rounded, Colors.orangeAccent),
        const SizedBox(height: 12),
        _buildCoachCard("Social Media Audit", "Clean up and style your digital presence.", Icons.share_rounded, Colors.blueAccent),
      ],
    );
  }

  Widget _buildCoachCard(String title, String desc, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.04),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
                Text(desc, style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildApproachStrategy() {
    final steps = [
      {'day': 'Day 1', 'label': 'Follow', 'icon': Icons.person_add_rounded},
      {'day': 'Day 3', 'label': 'Start Small Talk', 'icon': Icons.chat_bubble_outline_rounded},
      {'day': 'Day 7', 'label': 'Casual Conversation', 'icon': Icons.chat_rounded},
      {'day': 'Day 15', 'label': 'Ask For Coffee', 'icon': Icons.local_cafe_rounded},
    ];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.03),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        children: steps.map((s) => Padding(
          padding: const EdgeInsets.only(bottom: 15),
          child: Row(
            children: [
              Container(
                width: 70,
                padding: const EdgeInsets.symmetric(vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.blueAccent.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(child: Text(s['day'] as String, style: const TextStyle(color: Colors.blueAccent, fontWeight: FontWeight.bold, fontSize: 10))),
              ),
              const SizedBox(width: 15),
              Icon(s['icon'] as IconData, color: Colors.white24, size: 18),
              const SizedBox(width: 10),
              Expanded(child: Text(s['label'] as String, style: const TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.w500))),
            ],
          ),
        )).toList(),
      ),
    );
  }

  Widget _buildTopicSuggestions() {
    final topics = ["Movies", "Music", "Travel", "Food", "Hobbies", "Future Dreams"];
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: topics.map((t) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.white.withOpacity(0.1)),
        ),
        child: Text(t, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w500)),
      )).toList(),
    );
  }
}

class GaugePainter extends CustomPainter {
  final double value;
  final Color color;
  GaugePainter({required this.value, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height);
    final radius = size.width / 2;
    final basePaint = Paint()..color = Colors.white.withOpacity(0.05)..strokeWidth = 12..style = PaintingStyle.stroke..strokeCap = StrokeCap.round;
    final progressPaint = Paint()..shader = LinearGradient(colors: [color.withOpacity(0.5), color]).createShader(Rect.fromLTWH(0, 0, size.width, size.height))..strokeWidth = 12..style = PaintingStyle.stroke..strokeCap = StrokeCap.round;

    canvas.drawArc(Rect.fromCircle(center: center, radius: radius), math.pi, math.pi, false, basePaint);
    canvas.drawArc(Rect.fromCircle(center: center, radius: radius), math.pi, math.pi * value, false, progressPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
