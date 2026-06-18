import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:lovemate_ai/widgets/particle_engine.dart';

class RecoveryTasksScreen extends StatefulWidget {
  const RecoveryTasksScreen({super.key});

  @override
  State<RecoveryTasksScreen> createState() => _RecoveryTasksScreenState();
}

class _RecoveryTasksScreenState extends State<RecoveryTasksScreen> {
  final List<Map<String, dynamic>> _tasks = [
    {
      'title': 'Mindful Meditation',
      'desc': '10 minutes of deep breathing and emotional grounding.',
      'icon': Icons.self_improvement_rounded,
      'color': Colors.purpleAccent,
      'isDone': false,
    },
    {
      'title': 'Gratitude Journal',
      'desc': 'Write down 3 things you are thankful for today.',
      'icon': Icons.auto_stories_rounded,
      'color': Colors.blueAccent,
      'isDone': true,
    },
    {
      'title': 'Physical Exercise',
      'desc': '30 minutes of walking, yoga, or gym to boost endorphins.',
      'icon': Icons.fitness_center_rounded,
      'color': Colors.orangeAccent,
      'isDone': false,
    },
    {
      'title': 'Digital Cleanse',
      'desc': 'Avoid checking social media for the next 4 hours.',
      'icon': Icons.phonelink_erase_rounded,
      'color': Colors.tealAccent,
      'isDone': false,
    },
    {
      'title': 'Self-Affirmation',
      'desc': 'Look in the mirror and say: "I am enough and I am healing."',
      'icon': Icons.face_rounded,
      'color': Colors.pinkAccent,
      'isDone': false,
    },
  ];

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
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 20),
                        _buildProgressSummary(),
                        const SizedBox(height: 40),
                        const Text(
                          "HEALING STEPS",
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 2,
                          ),
                        ),
                        const SizedBox(height: 20),
                        _buildTasksList(),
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
            'DAILY QUESTS',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              letterSpacing: 3,
              fontSize: 14,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.history_rounded, color: Colors.blueAccent),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildProgressSummary() {
    int completedCount = _tasks.where((t) => t['isDone']).length;
    double progress = completedCount / _tasks.length;

    return Container(
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.04),
        borderRadius: BorderRadius.circular(35),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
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
                  value: progress,
                  strokeWidth: 8,
                  backgroundColor: Colors.white.withOpacity(0.05),
                  valueColor: const AlwaysStoppedAnimation<Color>(Colors.blueAccent),
                ),
              ),
              Text(
                "${(progress * 100).toInt()}%",
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(width: 25),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Daily Progress",
                  style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(
                  "$completedCount of ${_tasks.length} tasks finished",
                  style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 14),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTasksList() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _tasks.length,
      itemBuilder: (context, index) {
        final task = _tasks[index];
        return _buildTaskCard(task, index);
      },
    );
  }

  Widget _buildTaskCard(Map<String, dynamic> task, int index) {
    bool isDone = task['isDone'];
    Color color = task['color'];

    return GestureDetector(
      onTap: () {
        setState(() {
          _tasks[index]['isDone'] = !isDone;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.only(bottom: 20),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isDone ? color.withOpacity(0.08) : Colors.white.withOpacity(0.03),
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: isDone ? color.withOpacity(0.4) : Colors.white.withOpacity(0.08),
            width: 1.5,
          ),
          boxShadow: isDone
              ? [BoxShadow(color: color.withOpacity(0.1), blurRadius: 15)]
              : [],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(task['icon'], color: color, size: 24),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task['title'],
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      decoration: isDone ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    task['desc'],
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.4),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            _buildCustomCheckbox(isDone, color),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomCheckbox(bool isDone, Color color) {
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: isDone ? color : Colors.white24,
          width: 2,
        ),
        color: isDone ? color : Colors.transparent,
      ),
      child: isDone
          ? const Icon(Icons.check, color: Colors.black, size: 18)
          : null,
    );
  }
}
