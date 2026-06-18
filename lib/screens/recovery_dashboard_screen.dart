import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:lovemate_ai/screens/mood_tracker_screen.dart';
import 'package:lovemate_ai/screens/recovery_tasks_screen.dart';
import 'package:lovemate_ai/widgets/particle_engine.dart';

class RecoveryDashboardScreen extends StatefulWidget {
  const RecoveryDashboardScreen({super.key});

  @override
  State<RecoveryDashboardScreen> createState() => _RecoveryDashboardScreenState();
}

class _RecoveryDashboardScreenState extends State<RecoveryDashboardScreen> with TickerProviderStateMixin {
  late AnimationController _progressController;

  @override
  void initState() {
    super.initState();
    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..forward();
  }

  @override
  void dispose() {
    _progressController.dispose();
    super.dispose();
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
                _buildHeader(),
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 20),
                        _buildHealingProgressCard(),
                        const SizedBox(height: 40),
                        _buildSectionLabel("DAY WISE HEALING"),
                        const SizedBox(height: 15),
                        _buildHealingTimeline(),
                        const SizedBox(height: 40),
                        _buildSectionLabel("RECOVERY MODULES"),
                        const SizedBox(height: 15),
                        _buildRecoveryModulesGrid(),
                        const SizedBox(height: 30),
                        _buildAIInsightBox(),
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

  Widget _buildHeader() {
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
            'HEALING CENTER',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              letterSpacing: 3,
              fontSize: 14,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.favorite_rounded, color: Colors.pinkAccent),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildSectionLabel(String text) {
    return Text(
      text,
      style: TextStyle(
        color: Colors.pinkAccent.withOpacity(0.8),
        fontSize: 10,
        fontWeight: FontWeight.w900,
        letterSpacing: 2.5,
      ),
    );
  }

  Widget _buildHealingProgressCard() {
    return Container(
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.04),
        borderRadius: BorderRadius.circular(40),
        border: Border.all(color: Colors.pinkAccent.withOpacity(0.2), width: 1.5),
        boxShadow: [
          BoxShadow(color: Colors.pinkAccent.withOpacity(0.05), blurRadius: 30, offset: const Offset(0, 10)),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Self-Healing",
                    style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900),
                  ),
                  Text(
                    "Day 14 of 90 Journey",
                    style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 13, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.pinkAccent.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.auto_awesome, color: Colors.pinkAccent, size: 24),
              ),
            ],
          ),
          const SizedBox(height: 35),
          AnimatedBuilder(
            animation: _progressController,
            builder: (context, child) {
              return Column(
                children: [
                  Stack(
                    children: [
                      Container(
                        height: 10,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.05),
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      FractionallySizedBox(
                        widthFactor: 0.15 * _progressController.value,
                        child: Container(
                          height: 10,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(colors: [Colors.pinkAccent, Colors.purpleAccent]),
                            borderRadius: BorderRadius.circular(5),
                            boxShadow: [
                              BoxShadow(color: Colors.pinkAccent.withOpacity(0.4), blurRadius: 10),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("15% Resilience Built", style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 11, fontWeight: FontWeight.bold)),
                      const Text("Keep Rising", style: TextStyle(color: Colors.pinkAccent, fontSize: 11, fontWeight: FontWeight.w900)),
                    ],
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildHealingTimeline() {
    return SizedBox(
      height: 85,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: 90,
        itemBuilder: (context, index) {
          int day = index + 1;
          bool isCompleted = day < 14;
          bool isCurrent = day == 14;

          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: 65,
            margin: const EdgeInsets.only(right: 15),
            decoration: BoxDecoration(
              color: isCurrent
                  ? Colors.pinkAccent.withOpacity(0.15)
                  : isCompleted
                      ? Colors.pinkAccent.withOpacity(0.05)
                      : Colors.white.withOpacity(0.02),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(
                color: isCurrent
                    ? Colors.pinkAccent
                    : isCompleted
                        ? Colors.pinkAccent.withOpacity(0.2)
                        : Colors.white.withOpacity(0.05),
                width: isCurrent ? 1.5 : 1,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Day",
                  style: TextStyle(
                    color: isCompleted || isCurrent ? Colors.pinkAccent : Colors.white24,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "$day",
                  style: TextStyle(
                    color: isCompleted || isCurrent ? Colors.white : Colors.white24,
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildRecoveryModulesGrid() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _buildModuleCard(
                title: "Mood Tracker",
                subtitle: "Daily Check-in",
                icon: Icons.face_retouching_natural_rounded,
                color: Colors.orangeAccent,
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const MoodTrackerScreen())),
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: _buildModuleCard(
                title: "Healing Tasks",
                subtitle: "Actionable Steps",
                icon: Icons.checklist_rtl_rounded,
                color: Colors.blueAccent,
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const RecoveryTasksScreen())),
              ),
            ),
          ],
        ),
        const SizedBox(height: 15),
        _buildModuleCard(
          title: "AI Healing Companion",
          subtitle: "Talk it out without judgment",
          icon: Icons.psychology_outlined,
          color: Colors.purpleAccent,
          isWide: true,
          onTap: () {},
        ),
      ],
    );
  }

  Widget _buildModuleCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
    bool isWide = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            height: isWide ? 100 : 160,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.04),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: Colors.white.withOpacity(0.08)),
            ),
            child: isWide
                ? Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(color: color.withOpacity(0.15), shape: BoxShape.circle),
                        child: Icon(icon, color: color, size: 26),
                      ),
                      const SizedBox(width: 18),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 16)),
                            Text(subtitle, style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 12)),
                          ],
                        ),
                      ),
                      Icon(Icons.arrow_forward_ios_rounded, color: Colors.white.withOpacity(0.2), size: 14),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(color: color.withOpacity(0.15), shape: BoxShape.circle),
                        child: Icon(icon, color: color, size: 26),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 15)),
                          Text(subtitle, style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 11)),
                        ],
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }

  Widget _buildAIInsightBox() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(35),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.all(25),
          decoration: BoxDecoration(
            color: Colors.pinkAccent.withOpacity(0.05),
            borderRadius: BorderRadius.circular(35),
            border: Border.all(color: Colors.pinkAccent.withOpacity(0.15)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.auto_awesome, color: Colors.pinkAccent, size: 20),
                  const SizedBox(width: 12),
                  const Text(
                    "AI HEALING INSIGHT",
                    style: TextStyle(color: Colors.pinkAccent, fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 2),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              const Text(
                "It's okay to have bad days. Healing isn't linear. You've completed 14 days of conscious effort—that's more than most. Today, prioritize peace over productivity.",
                style: TextStyle(color: Colors.white, fontSize: 14, height: 1.6, fontWeight: FontWeight.w300),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
