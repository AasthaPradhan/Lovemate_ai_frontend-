import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lovemate_ai/screens/outfit_results_screen.dart';
import 'package:lovemate_ai/widgets/particle_engine.dart';

class OutfitGeneratorScreen extends StatefulWidget {
  const OutfitGeneratorScreen({super.key});

  @override
  State<OutfitGeneratorScreen> createState() => _OutfitGeneratorScreenState();
}

class _OutfitGeneratorScreenState extends State<OutfitGeneratorScreen> with TickerProviderStateMixin {
  String _selectedDateType = 'Dinner';
  String _selectedWeather = 'Rainy';
  bool _isScanning = false;

  late AnimationController _scannerController;
  late AnimationController _floatController;
  late AnimationController _shimmerController;

  final List<Map<String, dynamic>> _dateTypes = [
    {'label': 'Coffee', 'icon': Icons.coffee_rounded},
    {'label': 'Dinner', 'icon': Icons.wine_bar_rounded},
    {'label': 'Adventure', 'icon': Icons.explore_rounded},
  ];

  final List<Map<String, dynamic>> _weatherTypes = [
    {'label': 'Sunny', 'icon': Icons.wb_sunny_rounded, 'color': Colors.orangeAccent},
    {'label': 'Rainy', 'icon': Icons.umbrella_rounded, 'color': Colors.blueAccent},
    {'label': 'Cold', 'icon': Icons.ac_unit_rounded, 'color': Colors.cyanAccent},
  ];

  @override
  void initState() {
    super.initState();
    _scannerController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );

    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    _shimmerController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _scannerController.dispose();
    _floatController.dispose();
    _shimmerController.dispose();
    super.dispose();
  }

  void _generateOutfit() {
    HapticFeedback.mediumImpact();
    setState(() => _isScanning = true);
    
    _scannerController.forward(from: 0).then((_) {
      Future.delayed(const Duration(milliseconds: 500), () {
        if (mounted) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const OutfitResultsScreen()),
          );
          setState(() => _isScanning = false);
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F1A),
      body: Stack(
        children: [
          const DynamicParticleEngine(),
          _buildBackgroundGradient(),
          SafeArea(
            child: Column(
              children: [
                _buildAppBar(),
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 20),
                        _buildGlassPanel(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildSectionLabel("DATE TYPE"),
                              _buildDateChips(),
                              const SizedBox(height: 25),
                              _buildSectionLabel("WEATHER FORECAST"),
                              _buildWeatherSelectors(),
                            ],
                          ),
                        ),
                        const SizedBox(height: 35),
                        _buildSectionLabel("VIRTUAL CLOSET UPLOAD"),
                        _buildUploadContainer(),
                        const SizedBox(height: 50),
                        _buildLuxeButton(),
                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (_isScanning) _buildScanningOverlay(),
        ],
      ),
    );
  }

  Widget _buildBackgroundGradient() {
    return Container(
      decoration: BoxDecoration(
        gradient: RadialGradient(
          center: Alignment.center,
          radius: 1.5,
          colors: [
            const Color(0xFF4A0E2E).withOpacity(0.3),
            const Color(0xFF0F0F1A),
          ],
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
            'THE WARDROBE STUDIO',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              letterSpacing: 4,
              fontSize: 12,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.auto_awesome_outlined, color: Colors.pinkAccent),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildGlassPanel({required Widget child}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(25),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.04),
            borderRadius: BorderRadius.circular(25),
            border: Border.all(color: Colors.white.withOpacity(0.08)),
          ),
          child: child,
        ),
      ),
    );
  }

  Widget _buildSectionLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Text(
        text,
        style: TextStyle(
          color: Colors.pinkAccent.withOpacity(0.8),
          fontSize: 10,
          letterSpacing: 2,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }

  Widget _buildDateChips() {
    return Wrap(
      spacing: 12,
      children: _dateTypes.map((type) {
        bool isSelected = _selectedDateType == type['label'];
        return GestureDetector(
          onTap: () => setState(() => _selectedDateType = type['label']),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            decoration: BoxDecoration(
              color: isSelected ? Colors.pinkAccent.withOpacity(0.2) : Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(
                color: isSelected ? Colors.pinkAccent : Colors.white10,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(type['icon'], size: 16, color: isSelected ? Colors.pinkAccent : Colors.white38),
                const SizedBox(width: 8),
                Text(
                  type['label'],
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.white54,
                    fontSize: 12,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildWeatherSelectors() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: _weatherTypes.map((type) {
        bool isSelected = _selectedWeather == type['label'];
        return GestureDetector(
          onTap: () => setState(() => _selectedWeather = type['label']),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: 85,
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: isSelected ? type['color'].withOpacity(0.15) : Colors.white.withOpacity(0.03),
              borderRadius: BorderRadius.circular(15),
              border: Border.all(
                color: isSelected ? type['color'] : Colors.transparent,
              ),
              boxShadow: isSelected ? [BoxShadow(color: type['color'].withOpacity(0.2), blurRadius: 10)] : [],
            ),
            child: Column(
              children: [
                Icon(type['icon'], color: isSelected ? type['color'] : Colors.white24, size: 24),
                const SizedBox(height: 5),
                Text(
                  type['label'],
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.white24,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildUploadContainer() {
    return GestureDetector(
      onTap: _generateOutfit,
      child: Container(
        height: 200,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          color: Colors.white.withOpacity(0.01),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Premium Dotted Border
            CustomPaint(
              painter: DottedBorderPainter(
                color: Colors.pinkAccent.withOpacity(0.3),
                strokeWidth: 1.5,
                gap: 5,
              ),
              child: const SizedBox(height: 200, width: double.infinity),
            ),
            // Floating Hanger with Shimmer
            AnimatedBuilder(
              animation: _floatController,
              builder: (context, child) {
                return Transform.translate(
                  offset: Offset(0, -10 + (_floatController.value * 20)),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildShimmerIcon(Icons.checkroom_rounded),
                      const SizedBox(height: 15),
                      const Text(
                        "SNAP OR UPLOAD PHOTO",
                        style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        "AI will detect style & fabric",
                        style: TextStyle(color: Colors.white.withOpacity(0.3), fontSize: 10),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildShimmerIcon(IconData icon) {
    return AnimatedBuilder(
      animation: _shimmerController,
      builder: (context, child) {
        return ShaderMask(
          shaderCallback: (bounds) => LinearGradient(
            colors: const [Colors.pinkAccent, Colors.purpleAccent, Colors.pinkAccent],
            stops: [
              _shimmerController.value - 0.2,
              _shimmerController.value,
              _shimmerController.value + 0.2,
            ],
          ).createShader(bounds),
          child: Icon(icon, size: 50, color: Colors.white),
        );
      },
    );
  }

  Widget _buildLuxeButton() {
    return GestureDetector(
      onTap: _generateOutfit,
      child: Container(
        width: double.infinity,
        height: 60,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          gradient: const LinearGradient(colors: [Colors.pinkAccent, Colors.purpleAccent]),
          boxShadow: [
            BoxShadow(color: Colors.pinkAccent.withOpacity(0.4), blurRadius: 20, offset: const Offset(0, 10)),
          ],
        ),
        child: const Center(
          child: Text(
            "GENERATE OUTFIT",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, letterSpacing: 2),
          ),
        ),
      ),
    );
  }

  Widget _buildScanningOverlay() {
    return Container(
      color: Colors.black.withOpacity(0.85),
      width: double.infinity,
      height: double.infinity,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.center_focus_strong_rounded, size: 100, color: Colors.pinkAccent),
              const SizedBox(height: 30),
              const Text(
                "AI SCANNING CLOSET...",
                style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w900, letterSpacing: 4),
              ),
              const SizedBox(height: 10),
              Text(
                "Decoding Fabrics & Patterns",
                style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 12),
              ),
            ],
          ),
          AnimatedBuilder(
            animation: _scannerController,
            builder: (context, child) {
              return Positioned(
                top: MediaQuery.of(context).size.height * _scannerController.value,
                left: 0,
                right: 0,
                child: Container(
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.pinkAccent,
                    boxShadow: [
                      BoxShadow(color: Colors.pinkAccent.withOpacity(0.8), blurRadius: 25, spreadRadius: 3),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class DottedBorderPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double gap;

  DottedBorderPainter({required this.color, required this.strokeWidth, required this.gap});

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()..color = color..strokeWidth = strokeWidth..style = PaintingStyle.stroke;
    final Path path = Path()..addRRect(RRect.fromRectAndRadius(Rect.fromLTWH(0, 0, size.width, size.height), const Radius.circular(30)));
    final Path dashPath = Path();
    double distance = 0.0;
    for (final PathMetric metric in path.computeMetrics()) {
      while (distance < metric.length) {
        dashPath.addPath(metric.extractPath(distance, distance + gap), Offset.zero);
        distance += gap * 2;
      }
      distance = 0.0;
    }
    canvas.drawPath(dashPath, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
