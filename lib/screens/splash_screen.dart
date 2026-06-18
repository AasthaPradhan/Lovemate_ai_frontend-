import 'dart:math' as math;
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:lovemate_ai/screens/auth_screen.dart';
import 'package:lovemate_ai/widgets/particle_engine.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _mainController;
  late AnimationController _heartController;
  
  late Animation<double> _heartScale;
  late Animation<double> _heartRotationY;
  late Animation<double> _heartRotationX;
  
  @override
  void initState() {
    super.initState();

    // Main animation for staggered text and button
    _mainController = AnimationController(
      duration: const Duration(milliseconds: 3000),
      vsync: this,
    );

    // Heart Animation (Pulse + Floating tilt)
    _heartController = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    )..repeat(reverse: true);

    _heartScale = Tween<double>(begin: 1.0, end: 1.15).animate(
      CurvedAnimation(parent: _heartController, curve: Curves.easeInOut),
    );

    // Dynamic rotation on two axes for a more organic floating feel
    _heartRotationY = Tween<double>(begin: -0.3, end: 0.3).animate(
      CurvedAnimation(parent: _heartController, curve: Curves.easeInOut),
    );
    
    _heartRotationX = Tween<double>(begin: -0.15, end: 0.15).animate(
      CurvedAnimation(parent: _heartController, curve: Curves.easeInOut),
    );

    _mainController.forward();
  }

  @override
  void dispose() {
    _mainController.dispose();
    _heartController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F1A), // Dark elegant background for depth
      body: Stack(
        children: [
          // 1. Dynamic Particle Engine (Reused widget)
          const DynamicParticleEngine(),
          
          // Subtle Gradient Overlay
          Container(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment.center,
                radius: 1.5,
                colors: [
                  Colors.pinkAccent.withOpacity(0.05),
                  Colors.transparent,
                ],
              ),
            ),
          ),

          // 2. Foreground Content
          SafeArea(
            child: Center(
              child: Column(
                children: [
                  const Spacer(flex: 2),
                  
                  // Logo with cinematic fade
                  _buildCinematicReveal(
                    delay: 0.0,
                    duration: 0.4,
                    child: const Text(
                      'LoveMate AI',
                      style: TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 4,
                        shadows: [
                          Shadow(color: Colors.pinkAccent, blurRadius: 20),
                        ],
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 50),
                  
                  // --- HYPER-REALISTIC 3D FLOATING HEART ---
                  AnimatedBuilder(
                    animation: _heartController,
                    builder: (context, child) {
                      return Transform(
                        transform: Matrix4.identity()
                          ..setEntry(3, 2, 0.0015) // Perspective depth
                          ..rotateY(_heartRotationY.value)
                          ..rotateX(_heartRotationX.value)
                          ..scale(_heartScale.value),
                        alignment: Alignment.center,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            // Ambient Occlusion / Shadow below the heart
                            Transform.translate(
                              offset: const Offset(0, 45),
                              child: Transform(
                                transform: Matrix4.identity()
                                  ..rotateX(math.pi / 2.2),
                                alignment: Alignment.center,
                                child: Container(
                                  width: 100,
                                  height: 100,
                                  decoration: BoxDecoration(
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.pinkAccent.withOpacity(0.15),
                                        blurRadius: 40,
                                        spreadRadius: 5,
                                      ),
                                    ],
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                            ),
                            
                            // EXTRUSION: Multiple layers of the icon to create physical thickness (3D Volume)
                            for (int i = 1; i <= 12; i++)
                              Transform.translate(
                                offset: Offset(0, i * 0.8),
                                child: Icon(
                                  Icons.favorite,
                                  color: Color.lerp(
                                    const Color(0xFF880E4F), // Deep dark pink for shadow side
                                    Colors.pinkAccent, 
                                    i / 15,
                                  ),
                                  size: 140,
                                ),
                              ),
                            
                            // MAIN FRONT FACE with Glossy Finish Shader
                            ShaderMask(
                              shaderCallback: (bounds) => const LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  Color(0xFFFF80AB), // Shine color
                                  Colors.pinkAccent,   // Base color
                                  Color(0xFFC2185B), // Shadow color
                                ],
                              ).createShader(bounds),
                              child: const Icon(
                                Icons.favorite,
                                color: Colors.white,
                                size: 140,
                              ),
                            ),
                            
                            // SPECULAR HIGHLIGHT (The "Gloss" on top)
                            Positioned(
                              top: 35,
                              left: 35,
                              child: ImageFiltered(
                                imageFilter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                                child: Container(
                                  width: 45,
                                  height: 30,
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.4),
                                    borderRadius: const BorderRadius.all(Radius.elliptical(45, 30)),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 60),
                  
                  // 3. Interactive Glassmorphism Panel
                  _buildCinematicReveal(
                    delay: 0.3,
                    duration: 0.5,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 30),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(30),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.05),
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(
                                color: Colors.white.withOpacity(0.1),
                                width: 1.5,
                              ),
                            ),
                            child: Column(
                              children: [
                                _buildStaggeredText('Find Love.', 0.4),
                                _buildStaggeredText('Build Relationships.', 0.5),
                                _buildStaggeredText('Heal Better.', 0.6),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  
                  const Spacer(flex: 2),
                  
                  // Navigation to Auth Screen
                  _buildCinematicReveal(
                    delay: 0.8,
                    duration: 0.4,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 40),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.pinkAccent.withOpacity(0.3),
                              blurRadius: 20,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.of(context).push(
                              PageRouteBuilder(
                                pageBuilder: (context, animation, secondaryAnimation) => const AuthScreen(),
                                transitionsBuilder: (context, animation, secondaryAnimation, child) {
                                  return FadeTransition(opacity: animation, child: child);
                                },
                                transitionDuration: const Duration(milliseconds: 800),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.pinkAccent,
                            foregroundColor: Colors.white,
                            minimumSize: const Size(double.infinity, 60),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                            elevation: 0,
                          ),
                          child: const Text(
                            'GET STARTED',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 2,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCinematicReveal({required double delay, required double duration, required Widget child}) {
    final opacity = CurvedAnimation(
      parent: _mainController,
      curve: Interval(delay, delay + duration, curve: Curves.easeIn),
    );
    final slide = Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: Interval(delay, delay + duration, curve: Curves.easeOutBack),
      ),
    );

    return FadeTransition(
      opacity: opacity,
      child: SlideTransition(
        position: slide,
        child: child,
      ),
    );
  }

  Widget _buildStaggeredText(String text, double delay) {
    return _buildCinematicReveal(
      delay: delay,
      duration: 0.3,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 20,
            color: Colors.white.withOpacity(0.8),
            fontWeight: FontWeight.w300,
            letterSpacing: 1.2,
          ),
        ),
      ),
    );
  }
}
