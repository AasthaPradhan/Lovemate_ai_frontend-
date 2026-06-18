import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:lovemate_ai/widgets/particle_engine.dart';

class ChallengeRewardsScreen extends StatefulWidget {
  const ChallengeRewardsScreen({super.key});

  @override
  State<ChallengeRewardsScreen> createState() => _ChallengeRewardsScreenState();
}

class _ChallengeRewardsScreenState extends State<ChallengeRewardsScreen> with TickerProviderStateMixin {
  late AnimationController _fireController;

  @override
  void initState() {
    super.initState();
    _fireController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _fireController.dispose();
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
                      children: [
                        _buildStreakFire(),
                        const SizedBox(height: 40),
                        _buildSectionTitle('TROPHY ROOM'),
                        const SizedBox(height: 20),
                        _buildBadgesGrid(),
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
          colors: [Color(0xFF2A0B25), Color(0xFF0F0916)],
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
            'REWARDS',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              letterSpacing: 3,
              fontSize: 14,
            ),
          ),
          const SizedBox(width: 48), // Spacer to balance
        ],
      ),
    );
  }

  Widget _buildStreakFire() {
    return Column(
      children: [
        AnimatedBuilder(
          animation: _fireController,
          builder: (context, child) {
            return Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.orangeAccent.withOpacity(0.3 * _fireController.value),
                        blurRadius: 40,
                        spreadRadius: 10,
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.local_fire_department,
                  size: 80 + (10 * _fireController.value),
                  color: Colors.orangeAccent,
                ),
                Positioned(
                  bottom: 10,
                  child: Text(
                    '12',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      shadows: [
                        Shadow(color: Colors.black.withOpacity(0.5), blurRadius: 10, offset: const Offset(0, 4)),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
        const SizedBox(height: 10),
        const Text(
          'DAY STREAK',
          style: TextStyle(
            color: Colors.orangeAccent,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
            fontSize: 12,
          ),
        ),
        const Text(
          'Keep the fire burning!',
          style: TextStyle(color: Colors.white54, fontSize: 12),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w900,
          letterSpacing: 2,
        ),
      ),
    );
  }

  Widget _buildBadgesGrid() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      mainAxisSpacing: 20,
      crossAxisSpacing: 20,
      childAspectRatio: 0.85,
      children: [
        _buildBadgeCard('The Cooking Duo', Icons.restaurant_menu, Colors.amberAccent, true),
        _buildBadgeCard('Midnight Talkers', Icons.nightlight_round, Colors.purpleAccent, true),
        _buildBadgeCard('Travel Buddies', Icons.flight_takeoff, Colors.cyanAccent, true),
        _buildBadgeCard('Fitness Goals', Icons.fitness_center, Colors.orangeAccent, false),
        _buildBadgeCard('Money Savers', Icons.savings, Colors.greenAccent, false),
        _buildBadgeCard('Deep Connection', Icons.favorite, Colors.pinkAccent, true),
      ],
    );
  }

  Widget _buildBadgeCard(String name, IconData icon, Color color, bool unlocked) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        boxShadow: unlocked
            ? [
                BoxShadow(
                  color: color.withOpacity(0.2),
                  blurRadius: 15,
                  spreadRadius: 2,
                )
              ]
            : [],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            decoration: BoxDecoration(
              color: unlocked ? color.withOpacity(0.1) : Colors.white.withOpacity(0.02),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(
                color: unlocked ? color.withOpacity(0.5) : Colors.white.withOpacity(0.05),
                width: 1.5,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: unlocked
                        ? LinearGradient(
                            colors: [color, color.withOpacity(0.5)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          )
                        : null,
                    color: unlocked ? null : Colors.white.withOpacity(0.05),
                  ),
                  child: Icon(
                    icon,
                    size: 40,
                    color: unlocked ? Colors.white : Colors.white10,
                  ),
                ),
                const SizedBox(height: 15),
                Text(
                  name,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: unlocked ? Colors.white : Colors.white24,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                if (!unlocked)
                  const Padding(
                    padding: EdgeInsets.only(top: 5),
                    child: Icon(Icons.lock, color: Colors.white10, size: 14),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
