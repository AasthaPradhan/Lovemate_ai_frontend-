import 'dart:math';
import 'dart:ui';
import 'package:flutter/material.dart';

class FlagDetectorScreen extends StatefulWidget {
  const FlagDetectorScreen({super.key});

  @override
  State<FlagDetectorScreen> createState() => _FlagDetectorScreenState();
}

class _FlagDetectorScreenState extends State<FlagDetectorScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isAnalyzing = false;
  String _verdict = '';
  Color _verdictColor = Colors.white;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _startAnalysis() {
    setState(() {
      _isAnalyzing = true;
      _verdict = '';
    });
    _controller.repeat();

    Future.delayed(const Duration(seconds: 3), () {
      setState(() {
        _isAnalyzing = false;
        _controller.stop();
        _verdict = "Bro, she is worth the effort, don't overthink!";
        _verdictColor = Colors.greenAccent;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F1A),
      body: Stack(
        children: [
          // Radar Background
          Positioned(
            top: 150,
            left: MediaQuery.of(context).size.width / 2 - 150,
            child: _buildRadar(),
          ),

          SafeArea(
            child: Column(
              children: [
                _buildAppBar(),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 250), // Space for Radar
                        _buildSectionTitle('Analyze Behavior'),
                        _buildBehaviorCard(
                          'Texting Pattern',
                          'How fast do they reply?',
                          Icons.message_rounded,
                        ),
                        _buildBehaviorCard(
                          'Initiative',
                          'Who starts the convo?',
                          Icons.bolt_rounded,
                        ),
                        _buildBehaviorCard(
                          'In-person Vibe',
                          'Are they on their phone?',
                          Icons.people_rounded,
                        ),
                        const SizedBox(height: 30),
                        _buildAnalyzeButton(),
                        if (_verdict.isNotEmpty) _buildVerdictSection(),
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

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
          const Text(
            'FLAG DETECTOR',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.5,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRadar() {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Stack(
          alignment: Alignment.center,
          children: [
            // Static Rings
            ...List.generate(3, (index) => Container(
              width: (index + 1) * 100.0,
              height: (index + 1) * 100.0,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.orangeAccent.withOpacity(0.1)),
              ),
            )),
            // Rotating Beam
            Transform.rotate(
              angle: _controller.value * 2 * pi,
              child: Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: SweepGradient(
                    center: Alignment.center,
                    colors: [
                      Colors.transparent,
                      Colors.orangeAccent.withOpacity(0.5),
                      Colors.transparent,
                    ],
                    stops: const [0.0, 0.5, 0.5],
                  ),
                ),
              ),
            ),
            // Center Icon
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.orangeAccent.withOpacity(0.1),
                boxShadow: [
                  BoxShadow(
                    color: Colors.orangeAccent.withOpacity(0.2),
                    blurRadius: 20,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: const Icon(Icons.radar_rounded, color: Colors.orangeAccent, size: 40),
            ),
          ],
        );
      },
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.w900,
          letterSpacing: 1,
        ),
      ),
    );
  }

  Widget _buildBehaviorCard(String title, String subtitle, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.orangeAccent, size: 24),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                ),
                Text(
                  subtitle,
                  style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 12),
                ),
              ],
            ),
          ),
          const Icon(Icons.keyboard_arrow_down_rounded, color: Colors.white24),
        ],
      ),
    );
  }

  Widget _buildAnalyzeButton() {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        onPressed: _isAnalyzing ? null : _startAnalysis,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.orangeAccent,
          foregroundColor: Colors.black,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        child: Text(
          _isAnalyzing ? 'SCANNING...' : 'START RADAR SCAN',
          style: const TextStyle(fontWeight: FontWeight.w900),
        ),
      ),
    );
  }

  Widget _buildVerdictSection() {
    return Container(
      margin: const EdgeInsets.only(top: 30),
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: _verdictColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: _verdictColor.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          const Text(
            'COACH VERDICT',
            style: TextStyle(color: Colors.white38, fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 2),
          ),
          const SizedBox(height: 15),
          Text(
            _verdict,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: _verdictColor,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
