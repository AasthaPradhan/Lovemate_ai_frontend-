import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';

class CrushAnalysisScreen extends StatefulWidget {
  const CrushAnalysisScreen({super.key});

  @override
  State<CrushAnalysisScreen> createState() => _CrushAnalysisScreenState();
}

class _CrushAnalysisScreenState extends State<CrushAnalysisScreen> with SingleTickerProviderStateMixin {
  bool _isScanning = true;
  late AnimationController _scanningController;

  @override
  void initState() {
    super.initState();
    _scanningController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();

    // Simulate scanning for 3 seconds
    Timer(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _isScanning = false;
        });
        _scanningController.stop();
      }
    });
  }

  @override
  void dispose() {
    _scanningController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF09090F),
      body: Stack(
        children: [
          _buildBackground(),
          SafeArea(
            child: _isScanning ? _buildScanningView() : _buildAnalysisView(),
          ),
        ],
      ),
    );
  }

  Widget _buildBackground() {
    return Positioned.fill(
      child: Stack(
        children: [
          Positioned(
            bottom: -50,
            left: -50,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.purpleAccent.withOpacity(0.05)),
              child: BackdropFilter(filter: ImageFilter.blur(sigmaX: 80, sigmaY: 80), child: Container(color: Colors.transparent)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScanningView() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              AnimatedBuilder(
                animation: _scanningController,
                builder: (context, child) {
                  return Transform.rotate(
                    angle: _scanningController.value * 2 * 3.14159,
                    child: Container(
                      width: 150,
                      height: 150,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.blueAccent.withOpacity(0.2), width: 2),
                      ),
                      child: Stack(
                        children: [
                          Positioned(
                            top: 0,
                            left: 70,
                            child: Container(
                              width: 10,
                              height: 10,
                              decoration: const BoxDecoration(color: Colors.blueAccent, shape: BoxShape.circle),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              const Icon(Icons.psychology_outlined, color: Colors.blueAccent, size: 50),
            ],
          ),
          const SizedBox(height: 40),
          const Text(
            "AI SCANNING PROFILE...",
            style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w900, letterSpacing: 4),
          ),
          const SizedBox(height: 10),
          const Text(
            "Formulating psychological strategy",
            style: TextStyle(color: Colors.white38, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildAnalysisView() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),
          const SizedBox(height: 30),
          _buildBestTimeCard(),
          const SizedBox(height: 30),
          _buildSectionLabel("TOPICS TO DISCUSS"),
          const SizedBox(height: 10),
          _buildTopicList(
            topics: ["Recent travels", "Food preferences", "Future goals", "Pet stories"],
            isAvoid: false,
          ),
          const SizedBox(height: 30),
          _buildSectionLabel("TOPICS TO AVOID"),
          const SizedBox(height: 10),
          _buildTopicList(
            topics: ["Past relationships", "Deep politics", "Salary talk", "Ex-drama"],
            isAvoid: true,
          ),
          const SizedBox(height: 40),
          _buildFinalAction(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 20),
            const Text(
              "STRATEGY REVEAL",
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 20, letterSpacing: 1),
            ),
          ],
        ),
        const SizedBox(height: 10),
        const Text(
          "Based on your inputs, here's your tactical advantage.",
          style: TextStyle(color: Colors.white54, fontSize: 13),
        ),
      ],
    );
  }

  Widget _buildBestTimeCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.blueAccent.withOpacity(0.05),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.blueAccent.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(color: Colors.blueAccent.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
            child: const Icon(Icons.nights_stay_rounded, color: Colors.blueAccent, size: 30),
          ),
          const SizedBox(width: 20),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("🎯 PEAK RESPONSE TIME", style: TextStyle(color: Colors.blueAccent, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
              SizedBox(height: 5),
              Text("9:30 PM", style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w900)),
              Text("Late evening vibe is best.", style: TextStyle(color: Colors.white38, fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionLabel(String text) {
    return Text(
      text,
      style: const TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.w900, letterSpacing: 2),
    );
  }

  Widget _buildTopicList({required List<String> topics, required bool isAvoid}) {
    final color = isAvoid ? Colors.redAccent : Colors.greenAccent;
    final icon = isAvoid ? Icons.close_rounded : Icons.check_rounded;

    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: color.withOpacity(0.02),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: color.withOpacity(0.15)),
      ),
      child: Column(
        children: topics.map((topic) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              children: [
                Icon(icon, color: color, size: 18),
                const SizedBox(width: 15),
                Text(topic, style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w500)),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildFinalAction() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Colors.blueAccent, Colors.purpleAccent]),
        borderRadius: BorderRadius.circular(25),
      ),
      child: const Center(
        child: Text(
          "GET CONVERSATION STARTERS",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, letterSpacing: 1),
        ),
      ),
    );
  }
}
