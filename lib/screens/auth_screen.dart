import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:lovemate_ai/widgets/particle_engine.dart';
import 'package:lovemate_ai/screens/login_screen.dart';
import 'package:lovemate_ai/screens/register_screen.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F1A),
      body: Stack(
        children: [
          // 1. Cosmic Continuity: Persistent Particle Engine
          const DynamicParticleEngine(),
          
          // Cosmic Rose & Deep Velvet Gradient Background
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  const Color(0xFF0F0F1A), // Deep Velvet
                  const Color(0xFF4A0E2E).withOpacity(0.7), // Cosmic Rose
                  const Color(0xFF1A0B2E), // Deep Purple
                ],
              ),
            ),
          ),

          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: 20),
                    
                    // Refined Typography: Welcome Text
                    const Text(
                      'Welcome to',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w300,
                        color: Colors.white70,
                        letterSpacing: 1.2,
                      ),
                    ),
                    ShaderMask(
                      shaderCallback: (bounds) => const LinearGradient(
                        colors: [Colors.white, Color(0xFFFF80AB), Colors.pinkAccent],
                      ).createShader(bounds),
                      child: const Text(
                        'LoveMate AI',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 42,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                          letterSpacing: 1.5,
                          height: 1.1,
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: 50),

                    // 2. 3D Glassmorphic Auth Panel
                    ClipRRect(
                      borderRadius: BorderRadius.circular(40),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 25, sigmaY: 25),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 45, horizontal: 25),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.04),
                            borderRadius: BorderRadius.circular(40),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.12),
                              width: 1.5,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.3),
                                blurRadius: 40,
                                offset: const Offset(0, 20),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              // Stacked Premium Buttons: LOGIN
                              _buildTactileGradientButton(
                                text: 'LOGIN',
                                colors: [const Color(0xFFFF4081), const Color(0xFFC2185B)],
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (context) => const LoginScreen()),
                                  );
                                },
                              ),
                              const SizedBox(height: 22),
                              
                              // Stacked Premium Buttons: REGISTER
                              _buildTactileGradientButton(
                                text: 'CREATE ACCOUNT',
                                colors: [const Color(0xFFC2185B), const Color(0xFF880E4F)],
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (context) => const RegisterScreen()),
                                  );
                                },
                              ),
                              
                              const SizedBox(height: 40),
                              
                              // Elegant Divider with Text
                              Row(
                                children: [
                                  Expanded(child: _buildGlassDivider()),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 15),
                                    child: Text(
                                      'OR CONNECT WITH',
                                      style: TextStyle(
                                        color: Colors.white.withOpacity(0.3),
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 2,
                                      ),
                                    ),
                                  ),
                                  Expanded(child: _buildGlassDivider()),
                                ],
                              ),
                              
                              const SizedBox(height: 35),

                              // Social Logins (Translucent Glass Panels with Glowing Edges)
                              Row(
                                children: [
                                  Expanded(
                                    child: _buildSocialGlassCard(
                                      icon: Icons.g_mobiledata, 
                                      onPressed: () {},
                                    ),
                                  ),
                                  const SizedBox(width: 20),
                                  Expanded(
                                    child: _buildSocialGlassCard(
                                      icon: Icons.apple,
                                      onPressed: () {},
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: 35),
                    
                    // Subtle Details
                    TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom(foregroundColor: Colors.white.withOpacity(0.5)),
                      child: const Text(
                        'Trouble signing in?',
                        style: TextStyle(
                          fontWeight: FontWeight.w300,
                          fontSize: 14,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: 20),
                    // Elegant bottom indicator
                    Container(
                      width: 50,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTactileGradientButton({
    required String text,
    required List<Color> colors,
    required VoidCallback onPressed,
  }) {
    return Container(
      width: double.infinity,
      height: 62,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: colors,
        ),
        boxShadow: [
          BoxShadow(
            color: colors.first.withOpacity(0.4),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
          // Inner shine for tactile feel
          BoxShadow(
            color: Colors.white.withOpacity(0.2),
            blurRadius: 1,
            offset: const Offset(0, -2),
            spreadRadius: -1,
          ),
        ],
        border: Border.all(color: Colors.white.withOpacity(0.15), width: 1.5),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(30),
          child: Center(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: Colors.white,
                letterSpacing: 3,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSocialGlassCard({
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return Container(
      height: 65,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.03),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.white.withOpacity(0.1), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.pinkAccent.withOpacity(0.05),
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(22),
          child: Icon(icon, color: Colors.white.withOpacity(0.9), size: 36),
        ),
      ),
    );
  }

  Widget _buildGlassDivider() {
    return Container(
      height: 1,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.white.withOpacity(0.0),
            Colors.white.withOpacity(0.2),
            Colors.white.withOpacity(0.0),
          ],
        ),
      ),
    );
  }
}
