import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:lovemate_ai/widgets/particle_engine.dart';

class ChallengeDashboardScreen extends StatefulWidget {
  const ChallengeDashboardScreen({super.key});

  @override
  State<ChallengeDashboardScreen> createState() => _ChallengeDashboardScreenState();
}

class _ChallengeDashboardScreenState extends State<ChallengeDashboardScreen> with TickerProviderStateMixin {
  late TabController _tabController;
  late AnimationController _streakController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _streakController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _streakController.dispose();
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
                _buildStreakIndicator(),
                const SizedBox(height: 20),
                _buildTabEngine(),
                Expanded(
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      _buildChallengeList('Daily Spark', _dailyChallenges),
                      _buildChallengeList('Weekly Quest', _weeklyChallenges),
                      _buildChallengeList('Monthly Odyssey', _monthlyChallenges),
                    ],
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
            'DAILY ARENA',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              letterSpacing: 3,
              fontSize: 14,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.emoji_events_outlined, color: Colors.amberAccent),
            onPressed: () {
              // Navigate to Rewards Screen
            },
          ),
        ],
      ),
    );
  }

  Widget _buildStreakIndicator() {
    return AnimatedBuilder(
      animation: _streakController,
      builder: (context, child) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.05),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.orangeAccent.withOpacity(0.3)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              ShaderMask(
                shaderCallback: (bounds) => RadialGradient(
                  center: Alignment.center,
                  radius: 0.5,
                  colors: [Colors.orangeAccent, Colors.redAccent],
                  tileMode: TileMode.mirror,
                ).createShader(bounds),
                child: Icon(
                  Icons.local_fire_department,
                  color: Colors.white,
                  size: 30 + (5 * _streakController.value),
                ),
              ),
              const SizedBox(width: 10),
              const Text(
                '12 DAY STREAK',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  fontSize: 18,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTabEngine() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
      height: 60,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: TabBar(
            controller: _tabController,
            indicator: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              gradient: const LinearGradient(
                colors: [Colors.pinkAccent, Colors.purpleAccent],
              ),
            ),
            labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
            unselectedLabelColor: Colors.white54,
            tabs: const [
              Tab(text: 'Daily Spark'),
              Tab(text: 'Weekly Quest'),
              Tab(text: 'Monthly Odyssey'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildChallengeList(String category, List<Map<String, dynamic>> challenges) {
    return ListView.builder(
      padding: const EdgeInsets.all(24),
      itemCount: challenges.length,
      itemBuilder: (context, index) {
        return _buildChallengeCard(challenges[index]);
      },
    );
  }

  Widget _buildChallengeCard(Map<String, dynamic> challenge) {
    bool isCompleted = challenge['you'] && challenge['partner'];
    Color accentColor = challenge['color'] ?? Colors.pinkAccent;

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        boxShadow: isCompleted
            ? [
                BoxShadow(
                  color: accentColor.withOpacity(0.2),
                  blurRadius: 20,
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
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: isCompleted ? accentColor.withOpacity(0.1) : Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(
                color: isCompleted ? accentColor.withOpacity(0.5) : Colors.white.withOpacity(0.1),
                width: 1.5,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: accentColor.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        '+${challenge['xp']} XP',
                        style: TextStyle(
                          color: accentColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        _buildStatusIcon('YOU', challenge['you'], accentColor),
                        const SizedBox(width: 15),
                        _buildStatusIcon('PARTNER', challenge['partner'], accentColor),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  challenge['title'],
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  challenge['desc'],
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.6),
                    fontSize: 14,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatusIcon(String label, bool checked, Color color) {
    return Column(
      children: [
        Text(
          label,
          style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 8, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Icon(
          checked ? Icons.check_circle : Icons.circle_outlined,
          color: checked ? color : Colors.white24,
          size: 20,
        ),
      ],
    );
  }

  final List<Map<String, dynamic>> _dailyChallenges = [
    {
      'title': 'The Candid Shot',
      'desc': 'Send an unedited candid selfie to each other right now.',
      'xp': 10,
      'you': true,
      'partner': false,
      'color': Colors.cyanAccent,
    },
    {
      'title': 'Compliment Bomb',
      'desc': 'Record a 15-second voice note telling them one thing you admire about them today.',
      'xp': 15,
      'you': true,
      'partner': true,
      'color': Colors.pinkAccent,
    },
  ];

  final List<Map<String, dynamic>> _weeklyChallenges = [
    {
      'title': 'The Chef Duo',
      'desc': 'Cook a meal together where one person manages only ingredients and the other does the cooking.',
      'xp': 50,
      'you': false,
      'partner': false,
      'color': Colors.orangeAccent,
    },
  ];

  final List<Map<String, dynamic>> _monthlyChallenges = [
    {
      'title': 'Digital Detox Odyssey',
      'desc': 'Plan a 24-hour no-phone digital detox weekend trip.',
      'xp': 200,
      'you': false,
      'partner': false,
      'color': Colors.purpleAccent,
    },
  ];
}
