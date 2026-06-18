import 'dart:math' as math;
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lovemate_ai/screens/love_score_screen.dart';

class CompatibilityTestScreen extends StatefulWidget {
  const CompatibilityTestScreen({super.key});

  @override
  State<CompatibilityTestScreen> createState() => _CompatibilityTestScreenState();
}

class _CompatibilityTestScreenState extends State<CompatibilityTestScreen> with TickerProviderStateMixin {
  int _currentStep = 0;
  
  // Communication Style State
  double _myPosition = 0.3;
  double _partnerPosition = 0.7;

  // Life Goals State
  final List<String> _selectedGoals = [];
  
  late AnimationController _meshController;

  final List<Map<String, dynamic>> _lifeGoals = [
    {'label': 'Career Focused', 'icon': Icons.rocket_launch_rounded},
    {'label': 'Family Oriented', 'icon': Icons.home_rounded},
    {'label': 'Wanderlust', 'icon': Icons.public_rounded},
    {'label': 'Fitness Freak', 'icon': Icons.fitness_center_rounded},
    {'label': 'Artistic Soul', 'icon': Icons.palette_rounded},
    {'label': 'Gaming Duo', 'icon': Icons.videogame_asset_rounded},
    {'label': 'Intellectual', 'icon': Icons.psychology_rounded},
  ];

  @override
  void initState() {
    super.initState();
    _meshController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 15),
    )..repeat();
  }

  @override
  void dispose() {
    _meshController.dispose();
    super.dispose();
  }

  void _nextStep() {
    if (_currentStep < 1) {
      setState(() => _currentStep++);
    } else {
      HapticFeedback.heavyImpact();
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const LoveScoreScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0916),
      body: Stack(
        children: [
          _buildCosmicBackground(),
          _buildNetworkMesh(),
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
                        Text(
                          _currentStep == 0 ? "The Sync\nSession" : "Alignment\nMatrix",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 36,
                            fontWeight: FontWeight.w200,
                            letterSpacing: -1,
                          ),
                        ),
                        const SizedBox(height: 40),
                        _currentStep == 0 ? _buildCommunicationSliders() : _buildHoneycombGrid(),
                        const SizedBox(height: 60),
                        _buildProceedButton(),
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

  Widget _buildCosmicBackground() {
    return Positioned.fill(
      child: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.center,
            radius: 1.5,
            colors: [
              Color(0xFF2A0B25), // Velvet Deep Plum
              Color(0xFF0F0916), // Charcoal Black
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNetworkMesh() {
    return Positioned(
      top: 40,
      right: 10,
      child: AnimatedBuilder(
        animation: _meshController,
        builder: (context, child) {
          return CustomPaint(
            size: const Size(100, 100),
            painter: NetworkMeshPainter(
              progress: _meshController.value,
              // Mesh gets denser based on user progress and selections
              density: 5 + (_currentStep * 5) + _selectedGoals.length,
            ),
          );
        },
      ),
    );
  }

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white70, size: 20),
            onPressed: () => Navigator.pop(context),
          ),
          const Spacer(),
          const Text(
            "COMPATIBILITY LAB",
            style: TextStyle(
              color: Colors.purpleAccent,
              fontSize: 10,
              fontWeight: FontWeight.w900,
              letterSpacing: 3,
            ),
          ),
          const Spacer(),
          const SizedBox(width: 40),
        ],
      ),
    );
  }

  Widget _buildCommunicationSliders() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Communication Rhythm",
          style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        const Text(
          "Drag the dots to set your and your partner's texting vibe.",
          style: TextStyle(color: Colors.white38, fontSize: 14),
        ),
        const SizedBox(height: 60),
        _buildDualLiquidSlider(),
      ],
    );
  }

  Widget _buildDualLiquidSlider() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text("🐢 Late Responder", style: TextStyle(color: Colors.white24, fontSize: 11)),
            Text("Instant Texter ⚡", style: TextStyle(color: Colors.white24, fontSize: 11)),
          ],
        ),
        const SizedBox(height: 20),
        SizedBox(
          height: 120,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Liquid Track
              Container(
                height: 8,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              // User Handle
              Positioned(
                left: (MediaQuery.of(context).size.width - 48 - 40) * _myPosition,
                child: _buildSliderHandle("YOU", Colors.purpleAccent, (val) {
                  setState(() => _myPosition = val.clamp(0.0, 1.0));
                }),
              ),
              // Partner Handle
              Positioned(
                left: (MediaQuery.of(context).size.width - 48 - 40) * _partnerPosition,
                child: _buildSliderHandle("PARTNER", Colors.cyanAccent, (val) {
                  setState(() => _partnerPosition = val.clamp(0.0, 1.0));
                }),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSliderHandle(String label, Color color, Function(double) onDrag) {
    return GestureDetector(
      onHorizontalDragUpdate: (details) {
        double delta = details.primaryDelta! / (MediaQuery.of(context).size.width - 48 - 40);
        onDrag((label == "YOU" ? _myPosition : _partnerPosition) + delta);
      },
      child: Column(
        children: [
          Text(label, style: TextStyle(color: color, fontSize: 9, fontWeight: FontWeight.w900)),
          const SizedBox(height: 8),
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(color: color.withOpacity(0.4), blurRadius: 20, spreadRadius: 2),
              ],
              border: Border.all(color: Colors.white, width: 2),
            ),
            child: const Icon(Icons.unfold_more_rounded, color: Colors.white, size: 24),
          ),
        ],
      ),
    );
  }

  Widget _buildHoneycombGrid() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Life Goals & Hobbies",
          style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        const Text(
          "Tap the hexagonal fragments of your shared life.",
          style: TextStyle(color: Colors.white38, fontSize: 14),
        ),
        const SizedBox(height: 40),
        Center(
          child: Wrap(
            spacing: -12,
            runSpacing: -25,
            alignment: WrapAlignment.center,
            children: List.generate(_lifeGoals.length, (index) {
              final goal = _lifeGoals[index];
              bool isSelected = _selectedGoals.contains(goal['label']);
              return Padding(
                padding: EdgeInsets.only(top: index % 2 == 0 ? 0 : 45),
                child: GestureDetector(
                  onTap: () {
                    HapticFeedback.selectionClick();
                    setState(() {
                      if (isSelected) {
                        _selectedGoals.remove(goal['label']);
                      } else {
                        _selectedGoals.add(goal['label']);
                      }
                    });
                  },
                  child: _HoneycombChip(
                    label: goal['label'],
                    icon: goal['icon'],
                    isSelected: isSelected,
                  ),
                ),
              );
            }),
          ),
        ),
      ],
    );
  }

  Widget _buildProceedButton() {
    return GestureDetector(
      onTap: _nextStep,
      child: Container(
        width: double.infinity,
        height: 65,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: const LinearGradient(
            colors: [Color(0xFF8E2DE2), Color(0xFF4A00E0)],
          ),
          boxShadow: [
            BoxShadow(color: Colors.purpleAccent.withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 10)),
          ],
        ),
        child: Center(
          child: Text(
            _currentStep == 0 ? "LOCK RHYTHM" : "GENERATE COSMIC SYNC",
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, letterSpacing: 2),
          ),
        ),
      ),
    );
  }
}

class _HoneycombChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;

  const _HoneycombChip({required this.label, required this.icon, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 110,
      height: 120,
      child: CustomPaint(
        painter: HoneycombPainter(
          color: isSelected ? Colors.purpleAccent : Colors.white.withOpacity(0.04),
          isSelected: isSelected,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: isSelected ? Colors.white : Colors.white24, size: 28),
            const SizedBox(height: 6),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.white24,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HoneycombPainter extends CustomPainter {
  final Color color;
  final bool isSelected;

  HoneycombPainter({required this.color, required this.isSelected});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = _getHexPath(size);

    if (isSelected) {
      canvas.drawShadow(path, Colors.purpleAccent, 15, true);
    }

    canvas.drawPath(path, paint);

    final borderPaint = Paint()
      ..color = isSelected ? Colors.white.withOpacity(0.8) : Colors.white.withOpacity(0.1)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    canvas.drawPath(path, borderPaint);
    
    // Add subtle 3D highlight
    if (!isSelected) {
      final highlightPaint = Paint()
        ..color = Colors.white.withOpacity(0.05)
        ..strokeWidth = 1
        ..style = PaintingStyle.stroke;
      canvas.drawPath(_getHexPath(size, inset: 4), highlightPaint);
    }
  }

  Path _getHexPath(Size size, {double inset = 0}) {
    final path = Path();
    final w = size.width - (inset * 2);
    final h = size.height - (inset * 2);
    final x = inset;
    final y = inset;
    
    path.moveTo(x + w * 0.5, y);
    path.lineTo(x + w, y + h * 0.25);
    path.lineTo(x + w, y + h * 0.75);
    path.lineTo(x + w * 0.5, y + h);
    path.lineTo(x, y + h * 0.75);
    path.lineTo(x, y + h * 0.25);
    path.close();
    return path;
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class NetworkMeshPainter extends CustomPainter {
  final double progress;
  final int density;

  NetworkMeshPainter({required this.progress, required this.density});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.purpleAccent.withOpacity(0.2)
      ..strokeWidth = 0.5
      ..style = PaintingStyle.stroke;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    final points = <Offset>[];

    for (int i = 0; i < density; i++) {
      double angle = (i * 2 * math.pi / density) + (progress * 2 * math.pi);
      points.add(Offset(
        center.dx + radius * math.cos(angle),
        center.dy + radius * math.sin(angle),
      ));
    }

    for (int i = 0; i < points.length; i++) {
      for (int j = i + 1; j < points.length; j++) {
        if ((i - j).abs() < 5) {
          canvas.drawLine(points[i], points[j], paint);
        }
      }
      canvas.drawCircle(points[i], 2, Paint()..color = Colors.purpleAccent.withOpacity(0.6));
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
