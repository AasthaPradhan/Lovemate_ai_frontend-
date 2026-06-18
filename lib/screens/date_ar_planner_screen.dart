import 'dart:async';
import 'dart:math' as math;
import 'dart:ui';
import 'package:flutter/material.dart';

class DateARPlannerScreen extends StatefulWidget {
  const DateARPlannerScreen({super.key});

  @override
  State<DateARPlannerScreen> createState() => _DateARPlannerScreenState();
}

class _DateARPlannerScreenState extends State<DateARPlannerScreen> with TickerProviderStateMixin {
  late AnimationController _radarController;
  late AnimationController _pulseController;
  late AnimationController _floatController;

  @override
  void initState() {
    super.initState();
    _radarController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();

    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _radarController.dispose();
    _pulseController.dispose();
    _floatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Simulated Camera Background with Dark Tint
          _buildCameraMock(),
          
          // AR Overlay Content
          SafeArea(
            child: Stack(
              children: [
                _buildHeader(),
                _buildARMarkers(),
                _buildRadarHUD(),
                _buildScanningText(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCameraMock() {
    return Stack(
      children: [
        // This would be the CameraPreview in a real implementation
        Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: NetworkImage('https://images.unsplash.com/photo-1513635269975-59663e0ac1ad?q=80&w=2070&auto=format&fit=crop'),
              fit: BoxFit.cover,
            ),
          ),
        ),
        // Dark Tint Overlay
        Container(
          color: Colors.black.withOpacity(0.4),
        ),
        // Vignette effect
        Container(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              colors: [Colors.transparent, Colors.black.withOpacity(0.7)],
              stops: const [0.5, 1.0],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return Positioned(
      top: 20,
      left: 20,
      right: 20,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.5),
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFFC5A059).withOpacity(0.3)),
              ),
              child: const Icon(Icons.close_rounded, color: Color(0xFFC5A059), size: 20),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.5),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFFC5A059).withOpacity(0.3)),
            ),
            child: const Row(
              children: [
                Icon(Icons.radar_rounded, color: Color(0xFFC5A059), size: 16),
                SizedBox(width: 8),
                Text(
                  "AR SCANNER ACTIVE",
                  style: TextStyle(color: Color(0xFFC5A059), fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1),
                ),
              ],
            ),
          ),
          const SizedBox(width: 40),
        ],
      ),
    );
  }

  Widget _buildARMarkers() {
    return AnimatedBuilder(
      animation: _floatController,
      builder: (context, child) {
        final floatY = _floatController.value * 20;
        return Stack(
          children: [
            _buildMarker(
              top: 250 + floatY,
              left: 100,
              title: "Rose Cafe",
              vibe: "85% Romantic",
              distance: "200m",
            ),
            _buildMarker(
              top: 180 - floatY,
              right: 60,
              title: "Sky Lounge",
              vibe: "92% Vibe",
              distance: "450m",
            ),
          ],
        );
      },
    );
  }

  Widget _buildMarker({
    required double top,
    double? left,
    double? right,
    required String title,
    required String vibe,
    required String distance,
  }) {
    return Positioned(
      top: top,
      left: left,
      right: right,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.6),
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: const Color(0xFFC5A059).withOpacity(0.5)),
              boxShadow: [
                BoxShadow(color: const Color(0xFFC5A059).withOpacity(0.2), blurRadius: 15),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                    const SizedBox(height: 4),
                    Text("$vibe • $distance", style: const TextStyle(color: Color(0xFFC5A059), fontSize: 10)),
                  ],
                ),
              ),
            ),
          ),
          // Connector line
          Container(
            width: 1,
            height: 30,
            color: const Color(0xFFC5A059).withOpacity(0.5),
          ),
          Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(color: Color(0xFFC5A059), shape: BoxShape.circle),
          ),
        ],
      ),
    );
  }

  Widget _buildRadarHUD() {
    return Positioned(
      bottom: 40,
      left: 0,
      right: 0,
      child: Center(
        child: Container(
          width: 180,
          height: 180,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Pulse circles
              AnimatedBuilder(
                animation: _pulseController,
                builder: (context, child) {
                  return Stack(
                    alignment: Alignment.center,
                    children: [
                      _buildPulseRing(1.0 - _pulseController.value),
                      _buildPulseRing(1.0 - ((_pulseController.value + 0.5) % 1.0)),
                    ],
                  );
                },
              ),
              // Rotating Radar Mesh
              AnimatedBuilder(
                animation: _radarController,
                builder: (context, child) {
                  return Transform.rotate(
                    angle: _radarController.value * 2 * math.pi,
                    child: CustomPaint(
                      size: const Size(180, 180),
                      painter: RadarMeshPainter(),
                    ),
                  );
                },
              ),
              // Center point
              Container(
                width: 6,
                height: 6,
                decoration: const BoxDecoration(color: Color(0xFFC5A059), shape: BoxShape.circle),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPulseRing(double scale) {
    return Transform.scale(
      scale: 0.2 + (scale * 0.8),
      child: Container(
        width: 180,
        height: 180,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: const Color(0xFFC5A059).withOpacity(0.5 * (1.0 - scale)),
            width: 1,
          ),
        ),
      ),
    );
  }

  Widget _buildScanningText() {
    return Positioned(
      bottom: 20,
      left: 0,
      right: 0,
      child: Center(
        child: Text(
          "SCANNING ROMANTIC FREQUENCIES...",
          style: TextStyle(
            color: const Color(0xFFC5A059).withOpacity(0.6),
            fontSize: 8,
            letterSpacing: 3,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
    );
  }
}

class RadarMeshPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    final paint = Paint()
      ..color = const Color(0xFFC5A059).withOpacity(0.3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.5;

    // Draw grid
    canvas.drawCircle(center, radius * 0.33, paint);
    canvas.drawCircle(center, radius * 0.66, paint);
    canvas.drawCircle(center, radius, paint);
    
    // Draw crosslines
    canvas.drawLine(Offset(center.dx - radius, center.dy), Offset(center.dx + radius, center.dy), paint);
    canvas.drawLine(Offset(center.dx, center.dy - radius), Offset(center.dx, center.dy + radius), paint);

    // Draw sweep
    final sweepPaint = Paint()
      ..shader = SweepGradient(
        colors: [
          Colors.transparent,
          const Color(0xFFC5A059).withOpacity(0.5),
        ],
        stops: const [0.8, 1.0],
      ).createShader(Rect.fromCircle(center: center, radius: radius));
    
    final sweepPaint2 = Paint()
      ..color = const Color(0xFFC5A059).withOpacity(0.4)
      ..style = PaintingStyle.fill;

    canvas.drawArc(Rect.fromCircle(center: center, radius: radius), -0.5, 0.5, true, sweepPaint);
    
    // Draw a "blip"
    canvas.drawCircle(Offset(center.dx + 40, center.dy - 30), 3, sweepPaint2);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
