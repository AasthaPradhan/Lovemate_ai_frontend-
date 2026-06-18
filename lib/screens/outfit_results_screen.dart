import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class OutfitResultsScreen extends StatefulWidget {
  const OutfitResultsScreen({super.key});

  @override
  State<OutfitResultsScreen> createState() => _OutfitResultsScreenState();
}

class _OutfitResultsScreenState extends State<OutfitResultsScreen> {
  bool _showTick = false;

  final List<Map<String, dynamic>> _outfits = [
    {
      'title': 'COZY RAINY DINNER',
      'image': 'https://images.unsplash.com/photo-1617137968427-85924c800a22?q=80&w=1974&auto=format&fit=crop',
      'palette': [const Color(0xFF4A0E0E), const Color(0xFF1A1A2E), const Color(0xFFD4AF37)],
      'accessories': [
        {'name': 'Silver Watch', 'icon': Icons.watch_rounded},
        {'name': 'Woody Cologne', 'icon': Icons.opacity_rounded},
      ],
      'footwear': [
        {'name': 'Chelsea Boots', 'icon': Icons.ice_skating_rounded},
        {'name': 'Black Loafers', 'icon': Icons.snowshoeing_rounded},
      ],
      'verdict': "Since it's a cozy rainy evening dinner, this dark maroon turtleneck paired with an indigo denim jacket creates the perfect balance of warmth and effortlessly sharp style."
    }
  ];

  void _handleDoubleTap() {
    HapticFeedback.heavyImpact();
    setState(() {
      _showTick = true;
    });
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        setState(() => _showTick = false);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0E),
      body: Stack(
        children: [
          // Background
          _buildBackground(),
          SafeArea(
            child: Column(
              children: [
                _buildHeader(),
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      children: [
                        _buildOutfitShowcase(),
                        const SizedBox(height: 30),
                        _buildScrollerLane("ACCESSORIES", _outfits[0]['accessories']),
                        const SizedBox(height: 25),
                        _buildScrollerLane("FOOTWEAR", _outfits[0]['footwear']),
                        const SizedBox(height: 120),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          _buildVerdictCard(),
          if (_showTick) _buildTickOverlay(),
        ],
      ),
    );
  }

  Widget _buildBackground() {
    return Positioned.fill(
      child: Container(
        color: const Color(0xFF0A0A0E),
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
            icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 20),
            onPressed: () => Navigator.pop(context),
          ),
          const Text(
            "DIGITAL RUNWAY",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              letterSpacing: 4,
              fontSize: 12,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.bookmark_border_rounded, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildOutfitShowcase() {
    final outfit = _outfits[0];
    return GestureDetector(
      onDoubleTap: _handleDoubleTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 24),
        height: 450,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.5),
              blurRadius: 30,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: Stack(
            children: [
              // High-end flat-lay look
              Image.network(
                outfit['image'],
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
              ),
              // Magazine Gradient
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withOpacity(0.2),
                      Colors.transparent,
                      Colors.black.withOpacity(0.8),
                    ],
                  ),
                ),
              ),
              // Content Overlay
              Positioned(
                bottom: 30,
                left: 30,
                right: 30,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      outfit['title'],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.w100,
                        letterSpacing: 2,
                        fontFamily: 'Georgia',
                      ),
                    ),
                    const SizedBox(height: 15),
                    _buildColorPalette(outfit['palette']),
                  ],
                ),
              ),
              // Magazine Badge
              Positioned(
                top: 25,
                right: 25,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.6),
                    borderRadius: BorderRadius.circular(5),
                    border: Border.all(color: Colors.white24),
                  ),
                  child: const Text(
                    "AI STYLED",
                    style: TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold, letterSpacing: 2),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildColorPalette(List<Color> colors) {
    return Row(
      children: colors.map((color) {
        return Container(
          width: 12,
          height: 12,
          margin: const EdgeInsets.only(right: 8),
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white24),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildScrollerLane(String title, List<dynamic> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Text(
            title,
            style: const TextStyle(color: Colors.white30, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 2),
          ),
        ),
        const SizedBox(height: 15),
        SizedBox(
          height: 80,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 24),
            itemCount: items.length,
            itemBuilder: (context, index) {
              return Container(
                width: 160,
                margin: const EdgeInsets.only(right: 15),
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.03),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white.withOpacity(0.05)),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.05),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(items[index]['icon'], color: Colors.white, size: 20),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        items[index]['name'],
                        style: const TextStyle(color: Colors.white70, fontSize: 11, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildVerdictCard() {
    return Positioned(
      bottom: 30,
      left: 20,
      right: 20,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(25),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(25),
              border: Border.all(color: Colors.white10),
            ),
            child: Row(
              children: [
                const Icon(Icons.auto_awesome_rounded, color: Color(0xFFFF00FF), size: 30),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "STYLE COACH VERDICT",
                        style: TextStyle(color: Color(0xFFFF00FF), fontSize: 9, fontWeight: FontWeight.w900, letterSpacing: 1),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        _outfits[0]['verdict'],
                        style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 11, height: 1.4),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTickOverlay() {
    return Container(
      color: Colors.black26,
      child: Center(
        child: TweenAnimationBuilder(
          tween: Tween<double>(begin: 0, end: 1),
          duration: const Duration(milliseconds: 300),
          builder: (context, double value, child) {
            return Transform.scale(
              scale: value,
              child: Opacity(
                opacity: value,
                child: Container(
                  padding: const EdgeInsets.all(30),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.check_rounded, color: Colors.black, size: 50),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
