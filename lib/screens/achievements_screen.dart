import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:lovemate_ai/widgets/particle_engine.dart';

class AchievementsScreen extends StatefulWidget {
  const AchievementsScreen({super.key});

  @override
  State<AchievementsScreen> createState() => _AchievementsScreenState();
}

class _AchievementsScreenState extends State<AchievementsScreen> {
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
                        const SizedBox(height: 20),
                        _buildLevelCard(),
                        const SizedBox(height: 40),
                        _buildSectionTitle("UNLOCKED BADGES"),
                        const SizedBox(height: 20),
                        _buildBadgesGrid(),
                        const SizedBox(height: 40),
                        _buildSectionTitle("REWARDS POOL"),
                        const SizedBox(height: 20),
                        _buildRewardsList(),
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
          colors: [Color(0xFF1A0B2E), Color(0xFF0F0916)],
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
            'TROPHY ROOM',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              letterSpacing: 3,
              fontSize: 14,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.military_tech, color: Colors.amberAccent),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white70,
          fontSize: 10,
          fontWeight: FontWeight.bold,
          letterSpacing: 2,
        ),
      ),
    );
  }

  Widget _buildLevelCard() {
    return Container(
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.04),
        borderRadius: BorderRadius.circular(35),
        border: Border.all(color: Colors.amberAccent.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(color: Colors.amberAccent.withOpacity(0.05), blurRadius: 30),
        ],
      ),
      child: Column(
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Elite Guardian", style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                  Text("Level 14 Couple", style: TextStyle(color: Colors.amberAccent, fontWeight: FontWeight.bold)),
                ],
              ),
              Icon(Icons.workspace_premium, color: Colors.amberAccent, size: 40),
            ],
          ),
          const SizedBox(height: 30),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: 0.7,
              minHeight: 10,
              backgroundColor: Colors.white.withOpacity(0.05),
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.amberAccent),
            ),
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("2,450 XP", style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 12)),
              Text("Next Level: 3,000 XP", style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBadgesGrid() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 3,
      mainAxisSpacing: 15,
      crossAxisSpacing: 15,
      children: [
        _buildBadgeItem("First Date", Icons.wine_bar, Colors.pinkAccent),
        _buildBadgeItem("Communicator", Icons.chat_bubble, Colors.blueAccent),
        _buildBadgeItem("Traveler", Icons.flight, Colors.greenAccent),
        _buildBadgeItem("Goal Getter", Icons.track_changes, Colors.orangeAccent),
        _buildBadgeItem("Steady Love", Icons.favorite, Colors.redAccent),
        _buildBadgeItem("Planner", Icons.calendar_today, Colors.purpleAccent),
      ],
    );
  }

  Widget _buildBadgeItem(String name, IconData icon, Color color) {
    return Container(
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 30),
          const SizedBox(height: 5),
          Text(name, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white70, fontSize: 8, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildRewardsList() {
    return Column(
      children: [
        _buildRewardCard("Unlocked: Custom Profile Themes", "Level 10 Reward", true),
        _buildRewardCard("Next: 1 Week Elite Trial", "Level 15 Reward", false),
      ],
    );
  }

  Widget _buildRewardCard(String title, String subtitle, bool isUnlocked) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.02),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: isUnlocked ? Colors.greenAccent.withOpacity(0.2) : Colors.white.withOpacity(0.05)),
      ),
      child: Row(
        children: [
          Icon(isUnlocked ? Icons.check_circle : Icons.lock, color: isUnlocked ? Colors.greenAccent : Colors.white24, size: 24),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(color: isUnlocked ? Colors.white : Colors.white38, fontWeight: FontWeight.bold)),
                Text(subtitle, style: TextStyle(color: Colors.white24, fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
