import 'dart:ui';
import 'package:flutter/material.dart';

class RizzAcademyScreen extends StatefulWidget {
  const RizzAcademyScreen({super.key});

  @override
  State<RizzAcademyScreen> createState() => _RizzAcademyScreenState();
}

class _RizzAcademyScreenState extends State<RizzAcademyScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F1A),
      body: Stack(
        children: [
          // Background Glows
          Positioned(
            bottom: -50,
            right: -50,
            child: Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.purpleAccent.withOpacity(0.1),
              ),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 50, sigmaY: 50),
                child: Container(color: Colors.transparent),
              ),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                _buildAppBar(),
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      children: [
                        _buildUserStats(),
                        const SizedBox(height: 30),
                        _buildMissionPath(),
                        const SizedBox(height: 100),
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
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
          const Text(
            'RIZZ ACADEMY',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.5,
              fontSize: 16,
            ),
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              children: [
                Icon(Icons.bolt_rounded, color: Colors.yellowAccent, size: 16),
                SizedBox(width: 4),
                Text(
                  '1250 XP',
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
                ),
              ],
            ),
          ),
          const SizedBox(width: 15),
        ],
      ),
    );
  }

  Widget _buildUserStats() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.purpleAccent.withOpacity(0.2), Colors.transparent],
        ),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.purpleAccent.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 70,
                height: 70,
                child: CircularProgressIndicator(
                  value: 0.6,
                  strokeWidth: 6,
                  backgroundColor: Colors.white.withOpacity(0.05),
                  valueColor: const AlwaysStoppedAnimation<Color>(Colors.purpleAccent),
                ),
              ),
              const Text(
                '👑',
                style: TextStyle(fontSize: 30),
              ),
            ],
          ),
          const SizedBox(width: 20),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Current Rank',
                  style: TextStyle(color: Colors.white60, fontSize: 12),
                ),
                Text(
                  'Smooth Talker',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Next: Rizz Master (Level 12)',
                  style: TextStyle(color: Colors.purpleAccent, fontSize: 11, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMissionPath() {
    return Column(
      children: [
        _buildMissionNode(1, 'Subtle Compliment', 'Drop it on their story', true, true),
        _buildPathLine(true),
        _buildMissionNode(2, 'Name Dropper', 'Use their name in text', true, false),
        _buildPathLine(true),
        _buildMissionNode(3, 'The Cliffhanger', 'End chat on a high note', false, true),
        _buildPathLine(false),
        _buildMissionNode(4, 'Deep Question', 'Ask about their childhood', false, false),
        _buildPathLine(false),
        _buildMissionNode(5, 'The First Date', 'Lock the meeting', false, true),
      ],
    );
  }

  Widget _buildMissionNode(int level, String title, String subtitle, bool isCompleted, bool isLeft) {
    return Padding(
      padding: EdgeInsets.only(
        left: isLeft ? 40 : 150,
        right: isLeft ? 150 : 40,
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: () {},
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isCompleted ? Colors.purpleAccent : Colors.white.withOpacity(0.1),
                  width: 3,
                ),
                boxShadow: isCompleted ? [
                  BoxShadow(
                    color: Colors.purpleAccent.withOpacity(0.3),
                    blurRadius: 15,
                    spreadRadius: 2,
                  )
                ] : null,
              ),
              child: CircleAvatar(
                radius: 35,
                backgroundColor: isCompleted ? Colors.purpleAccent : Colors.white.withOpacity(0.05),
                child: isCompleted 
                  ? const Icon(Icons.check_rounded, color: Colors.white, size: 30)
                  : Text('$level', style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isCompleted ? Colors.white : Colors.white38,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isCompleted ? Colors.white60 : Colors.white24,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPathLine(bool isCompleted) {
    return Container(
      width: 4,
      height: 60,
      margin: const EdgeInsets.symmetric(vertical: 5),
      decoration: BoxDecoration(
        color: isCompleted ? Colors.purpleAccent.withOpacity(0.5) : Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }
}
