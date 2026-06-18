import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:lovemate_ai/widgets/particle_engine.dart';

class RelationshipCalendarScreen extends StatefulWidget {
  const RelationshipCalendarScreen({super.key});

  @override
  State<RelationshipCalendarScreen> createState() => _RelationshipCalendarScreenState();
}

class _RelationshipCalendarScreenState extends State<RelationshipCalendarScreen> {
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
                        _buildAIReminderBanner(),
                        const SizedBox(height: 30),
                        _buildCalendarView(),
                        const SizedBox(height: 30),
                        _buildSectionTitle("UPCOMING EVENTS"),
                        _buildEventList(),
                        const SizedBox(height: 30),
                        _buildSectionTitle("COUPLE SYNC"),
                        _buildCoupleSyncCard(),
                        const SizedBox(height: 30),
                        _buildSectionTitle("RELATIONSHIP STREAKS"),
                        _buildStreaksSection(),
                        const SizedBox(height: 30),
                        _buildSectionTitle("HABIT TRACKER"),
                        _buildHabitTracker(),
                        const SizedBox(height: 30),
                        _buildSectionTitle("IMPORTANT DATES"),
                        _buildImportantDatesTracker(),
                        const SizedBox(height: 30),
                        _buildSectionTitle("WEDDING TIMELINE"),
                        _buildWeddingTimeline(),
                        const SizedBox(height: 120),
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
          const SizedBox(width: 40),
          const Text(
            'RELATIONSHIP CALENDAR',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, letterSpacing: 2, fontSize: 14),
          ),
          IconButton(
            icon: const Icon(Icons.notifications_active_outlined, color: Colors.pinkAccent),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildAIReminderBanner() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.pinkAccent.withOpacity(0.2), Colors.purpleAccent.withOpacity(0.1)],
        ),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.pinkAccent.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          const Icon(Icons.auto_awesome, color: Colors.pinkAccent, size: 28),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "AI ASSISTANT",
                  style: TextStyle(color: Colors.pinkAccent, fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 1),
                ),
                const SizedBox(height: 5),
                Text(
                  "You haven't planned a date in 3 weeks. Emma's birthday is in 7 days!",
                  style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 13, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCalendarView() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.03),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("August 2024", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
              Row(
                children: [
                  Icon(Icons.chevron_left, color: Colors.white.withOpacity(0.5)),
                  const SizedBox(width: 20),
                  Icon(Icons.chevron_right, color: Colors.white.withOpacity(0.5)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: ["M", "T", "W", "T", "F", "S", "S"].map((d) => Text(d, style: TextStyle(color: Colors.white.withOpacity(0.3), fontSize: 12, fontWeight: FontWeight.bold))).toList(),
          ),
          const SizedBox(height: 15),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 7, mainAxisSpacing: 10, crossAxisSpacing: 10),
            itemCount: 31,
            itemBuilder: (context, index) {
              int day = index + 1;
              bool hasEvent = [12, 15, 18, 20].contains(day);
              return Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: hasEvent ? Colors.pinkAccent.withOpacity(0.2) : Colors.transparent,
                  border: day == 15 ? Border.all(color: Colors.pinkAccent) : null,
                ),
                child: Center(
                  child: Text(
                    "$day",
                    style: TextStyle(
                      color: hasEvent ? Colors.pinkAccent : Colors.white.withOpacity(0.6),
                      fontWeight: hasEvent ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Text(
        title,
        style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w900, letterSpacing: 1.5),
      ),
    );
  }

  Widget _buildEventList() {
    final events = [
      {'date': '12 Aug', 'title': 'Anniversary', 'icon': Icons.favorite, 'color': Colors.pinkAccent},
      {'date': '15 Aug', 'title': 'Date Night', 'icon': Icons.wine_bar, 'color': Colors.orangeAccent},
      {'date': '18 Aug', 'title': 'Emma\'s Birthday', 'icon': Icons.cake, 'color': Colors.purpleAccent},
      {'date': '20 Aug', 'title': 'Surprise Event', 'icon': Icons.auto_awesome, 'color': Colors.cyanAccent},
    ];

    return Column(
      children: events.map((event) => _buildEventItem(event)).toList(),
    );
  }

  Widget _buildEventItem(Map<String, dynamic> event) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.03),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            padding: const EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(color: (event['color'] as Color).withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
            child: Center(
              child: Text(
                (event['date'] as String).split(' ')[0],
                style: TextStyle(color: event['color'] as Color, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(event['title'] as String, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                Text("August 2024", style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 12)),
              ],
            ),
          ),
          Icon(event['icon'] as IconData, color: (event['color'] as Color).withOpacity(0.5)),
        ],
      ),
    );
  }

  Widget _buildCoupleSyncCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.03),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.blueAccent.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              _buildAvatarStack(),
              const SizedBox(width: 15),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Schedule Sync", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    Text("Shared calendars connected", style: TextStyle(color: Colors.white38, fontSize: 12)),
                  ],
                ),
              ),
              const Icon(Icons.sync, color: Colors.blueAccent, size: 20),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(color: Colors.blueAccent.withOpacity(0.05), borderRadius: BorderRadius.circular(15)),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Suggested Slot:", style: TextStyle(color: Colors.white70, fontSize: 12)),
                Text("Saturday, 7 PM", style: TextStyle(color: Colors.blueAccent, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAvatarStack() {
    return SizedBox(
      width: 60,
      height: 35,
      child: Stack(
        children: [
          const CircleAvatar(radius: 17, backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=32')),
          Positioned(
            left: 20,
            child: Container(
              decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: const Color(0xFF0F0916), width: 2)),
              child: const CircleAvatar(radius: 17, backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=26')),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStreaksSection() {
    return Row(
      children: [
        _buildStreakCard("Good Morning", "30 Days", Icons.wb_sunny_rounded, Colors.orangeAccent),
        const SizedBox(width: 15),
        _buildStreakCard("Weekly Date", "4 Weeks", Icons.favorite_rounded, Colors.pinkAccent),
      ],
    );
  }

  Widget _buildStreakCard(String title, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.03),
          borderRadius: BorderRadius.circular(25),
          border: Border.all(color: color.withOpacity(0.1)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 30),
            const SizedBox(height: 10),
            Text(value, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w900)),
            const SizedBox(height: 5),
            Text(title, style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 10), textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }

  Widget _buildHabitTracker() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.03),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        children: [
          _buildHabitRow("Weekly Call", 0.7, Colors.blueAccent),
          _buildHabitRow("Monthly Date", 1.0, Colors.pinkAccent),
          _buildHabitRow("Monthly Surprise", 0.4, Colors.purpleAccent),
        ],
      ),
    );
  }

  Widget _buildHabitRow(String title, double progress, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: const TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.w500)),
              Text("${(progress * 100).toInt()}%", style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 6,
              backgroundColor: Colors.white.withOpacity(0.05),
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImportantDatesTracker() {
    final dates = [
      {'label': 'First Meet', 'date': 'Jan 15, 2022'},
      {'label': 'First Date', 'date': 'Jan 22, 2022'},
      {'label': 'Proposal Day', 'date': 'Aug 12, 2023'},
      {'label': 'Anniversary', 'date': 'Aug 12'},
    ];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.03),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        children: dates.map((d) => Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(d['label']!, style: const TextStyle(color: Colors.white60)),
              Text(d['date']!, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ],
          ),
        )).toList(),
      ),
    );
  }

  Widget _buildWeddingTimeline() {
    final steps = [
      {'step': 'Venue Booking', 'done': true},
      {'step': 'Photography', 'done': true},
      {'step': 'Invitations', 'done': false},
      {'step': 'Catering', 'done': false},
    ];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [Colors.amber.withOpacity(0.1), Colors.transparent]),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.amber.withOpacity(0.2)),
      ),
      child: Column(
        children: steps.map((s) => Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Row(
            children: [
              Icon(s['done'] as bool ? Icons.check_circle : Icons.radio_button_unchecked, color: s['done'] as bool ? Colors.amber : Colors.white24, size: 18),
              const SizedBox(width: 12),
              Text(s['step'] as String, style: TextStyle(color: s['done'] as bool ? Colors.white : Colors.white38, fontSize: 13)),
            ],
          ),
        )).toList(),
      ),
    );
  }
}
