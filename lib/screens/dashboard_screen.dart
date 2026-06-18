import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:lovemate_ai/screens/ai_chat_screen.dart';
import 'package:lovemate_ai/screens/crush_coach_screen.dart';
import 'package:lovemate_ai/screens/date_planner_screen.dart';
import 'package:lovemate_ai/screens/gift_planner_screen.dart';
import 'package:lovemate_ai/screens/love_score_screen.dart';
import 'package:lovemate_ai/screens/outfit_generator_screen.dart';
import 'package:lovemate_ai/screens/relationship_overview_screen.dart';
import 'package:lovemate_ai/screens/relationship_health_screen.dart';
import 'package:lovemate_ai/screens/challenge_dashboard_screen.dart';
import 'package:lovemate_ai/screens/goals_dashboard_screen.dart';
import 'package:lovemate_ai/screens/relationship_timeline_screen.dart';
import 'package:lovemate_ai/screens/private_memories_screen.dart';
import 'package:lovemate_ai/screens/recovery_dashboard_screen.dart';
import 'package:lovemate_ai/screens/profile_screen.dart';
import 'package:lovemate_ai/screens/relationship_calendar_screen.dart';
import 'package:lovemate_ai/screens/date_plan_result_screen.dart';
import 'package:lovemate_ai/widgets/particle_engine.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;
  double _budget = 2000;
  String _dateType = 'Dinner';
  final TextEditingController _cityController = TextEditingController(text: 'Mumbai');
  bool _isManualCity = false;
  bool _isDetectingLocation = false;

  final List<String> _popularCities = ['Mumbai', 'Delhi', 'Bangalore', 'Pune', 'Hyderabad', 'Goa'];

  @override
  void dispose() {
    _cityController.dispose();
    super.dispose();
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour >= 5 && hour < 12) {
      return 'Good Morning';
    } else if (hour >= 12 && hour < 17) {
      return 'Good Afternoon';
    } else if (hour >= 17 && hour < 21) {
      return 'Good Evening';
    } else {
      return 'Good Night';
    }
  }

  void _detectLocation() {
    setState(() {
      _isDetectingLocation = true;
      _isManualCity = false;
    });
    // Simulate real location detection
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        setState(() {
          _cityController.text = "Mumbai (Current)";
          _isDetectingLocation = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F1A),
      extendBody: true,
      bottomNavigationBar: _buildBottomNavBar(),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    switch (_selectedIndex) {
      case 0:
        return _buildHomeTab();
      case 1:
        return const AIChatScreen();
      case 2:
        return const RelationshipCalendarScreen();
      case 3:
        return const ProfileScreen();
      default:
        return _buildHomeTab();
    }
  }

  Widget _buildHomeTab() {
    return Stack(
      children: [
        const DynamicParticleEngine(),
        Container(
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
        ),
        SafeArea(
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(child: _buildHeader()),
              SliverToBoxAdapter(child: _buildLoveScoreSection()),
              SliverToBoxAdapter(child: _buildQuickDatePlanner()),
              SliverToBoxAdapter(child: _buildSectionTitle('🤖 AI Companions')),
              SliverToBoxAdapter(child: _buildAICoreSection()),
              SliverToBoxAdapter(child: _buildSectionTitle('📅 Smart Planners')),
              SliverToBoxAdapter(child: _buildSmartPlannersSection()),
              SliverToBoxAdapter(child: _buildSectionTitle('💖 Our Journey')),
              SliverToBoxAdapter(child: _buildJourneySection()),
              SliverToBoxAdapter(child: _buildSectionTitle('💔 Healing & Recovery')),
              SliverToBoxAdapter(child: _buildHealingSection()),
              const SliverToBoxAdapter(child: SizedBox(height: 120)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${_getGreeting()}, Alex',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const Text(
                'Welcome back to LoveMate AI',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                  fontWeight: FontWeight.w300,
                ),
              ),
            ],
          ),
          GestureDetector(
            onTap: () => setState(() => _selectedIndex = 3),
            child: Stack(
              children: [
                Container(
                  padding: const EdgeInsets.all(2),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [Colors.pinkAccent, Colors.purpleAccent],
                    ),
                  ),
                  child: const CircleAvatar(
                    radius: 25,
                    backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=32'),
                  ),
                ),
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                      border: Border.all(color: const Color(0xFF0F0F1A), width: 2),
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

  Widget _buildQuickDatePlanner() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(35),
        border: Border.all(color: Colors.pinkAccent.withOpacity(0.2)),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Colors.pinkAccent.withOpacity(0.1), Colors.transparent],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.auto_awesome, color: Colors.pinkAccent, size: 20),
              const SizedBox(width: 10),
              Text(
                "QUICK AI DATE PLANNER",
                style: TextStyle(color: Colors.pinkAccent.withOpacity(0.8), fontSize: 11, fontWeight: FontWeight.w900, letterSpacing: 2),
              ),
            ],
          ),
          const SizedBox(height: 25),
          
          // Location Selection Mode
          Row(
            children: [
              Expanded(
                child: _buildLocationTab(
                  label: "CURRENT",
                  icon: Icons.my_location,
                  isSelected: !_isManualCity,
                  onTap: _detectLocation,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _buildLocationTab(
                  label: "SELECT CITY",
                  icon: Icons.location_city,
                  isSelected: _isManualCity,
                  onTap: () => setState(() => _isManualCity = true),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          
          // City Input/Selection
          if (_isManualCity)
            _buildCityInput()
          else
            _buildCurrentLocationDisplay(),
            
          const SizedBox(height: 25),
          const Text("Budget Range", style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold)),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              trackHeight: 2,
              activeTrackColor: Colors.pinkAccent,
              inactiveTrackColor: Colors.white10,
              thumbColor: Colors.white,
              overlayColor: Colors.pinkAccent.withOpacity(0.2),
            ),
            child: Slider(
              value: _budget,
              min: 500,
              max: 10000,
              divisions: 19,
              label: "₹${_budget.toInt()}",
              onChanged: (val) => setState(() => _budget = val),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("₹500", style: TextStyle(color: Colors.white.withOpacity(0.3), fontSize: 10)),
              Text("₹${_budget.toInt()}", style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
              Text("₹10k+", style: TextStyle(color: Colors.white.withOpacity(0.3), fontSize: 10)),
            ],
          ),
          const SizedBox(height: 20),
          const Text("Date Type", style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: ['Coffee', 'Dinner', 'Movie', 'Park Walk', 'Adventure'].map((type) {
                bool isSelected = _dateType == type;
                return GestureDetector(
                  onTap: () => setState(() => _dateType = type),
                  child: Container(
                    margin: const EdgeInsets.only(right: 10),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.pinkAccent : Colors.white.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: isSelected ? Colors.pinkAccent : Colors.white.withOpacity(0.1)),
                    ),
                    child: Text(
                      type,
                      style: TextStyle(color: isSelected ? Colors.white : Colors.white60, fontSize: 12, fontWeight: isSelected ? FontWeight.bold : FontWeight.normal),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 25),
          GestureDetector(
            onTap: () {
              final requestData = {
                "budget": _budget.toInt(),
                "dateType": _dateType,
                "city": _cityController.text.replaceAll(" (Current)", ""), 
                "relationshipStatus": "Dating",
                "interests": ["Music", "Food"],
                "preferredTime": "Evening"
              };
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DatePlanResultScreen(requestData: requestData),
                ),
              );
            },
            child: Container(
              width: double.infinity,
              height: 55,
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Colors.pinkAccent, Colors.purpleAccent]),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: Colors.pinkAccent.withOpacity(0.3), blurRadius: 15, offset: const Offset(0, 5))],
              ),
              child: const Center(
                child: Text(
                  "GENERATE AI PLAN",
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, letterSpacing: 1),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLocationTab({required String label, required IconData icon, required bool isSelected, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? Colors.pinkAccent.withOpacity(0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: isSelected ? Colors.pinkAccent : Colors.white.withOpacity(0.1)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 14, color: isSelected ? Colors.pinkAccent : Colors.white38),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.white38,
                fontSize: 10,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCurrentLocationDisplay() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.03),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Row(
        children: [
          Icon(Icons.location_on, color: Colors.pinkAccent, size: 18),
          const SizedBox(width: 12),
          Text(
            _isDetectingLocation ? "Detecting location..." : _cityController.text,
            style: const TextStyle(color: Colors.white, fontSize: 14),
          ),
          const Spacer(),
          if (_isDetectingLocation)
            const SizedBox(width: 15, height: 15, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.pinkAccent)),
        ],
      ),
    );
  }

  Widget _buildCityInput() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.03),
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.white.withOpacity(0.05)),
          ),
          child: TextField(
            controller: _cityController,
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              hintText: "Enter city name...",
              hintStyle: TextStyle(color: Colors.white.withOpacity(0.2)),
              border: InputBorder.none,
              icon: const Icon(Icons.search, color: Colors.pinkAccent, size: 18),
            ),
          ),
        ),
        const SizedBox(height: 10),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: _popularCities.map((city) {
              return GestureDetector(
                onTap: () => setState(() => _cityController.text = city),
                child: Container(
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: _cityController.text == city ? Colors.pinkAccent : Colors.transparent),
                  ),
                  child: Text(
                    city,
                    style: const TextStyle(color: Colors.white70, fontSize: 10),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildLoveScoreSection() {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const LoveScoreScreen()),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: Colors.white.withOpacity(0.1)),
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Row(
                  children: [
                    Icon(Icons.whatshot, color: Colors.orangeAccent),
                    SizedBox(width: 8),
                    Text(
                      'Daily Love Score: 85%',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Text(
                  'High',
                  style: TextStyle(
                    color: Colors.pinkAccent.withOpacity(0.8),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: 0.85,
                minHeight: 8,
                backgroundColor: Colors.white.withOpacity(0.1),
                valueColor: const AlwaysStoppedAnimation<Color>(Colors.pinkAccent),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 25, 24, 15),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.bold,
          letterSpacing: 1,
        ),
      ),
    );
  }

  Widget _buildAICoreSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          Expanded(
            child: _buildHeroCard(
              title: 'AI Relationship Chat',
              subtitle: '24/7 Support',
              icon: Icons.chat_bubble_rounded,
              color: Colors.blueAccent,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AIChatScreen()),
                );
              },
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: _buildHeroCard(
              title: 'Crush Coach',
              subtitle: 'Dating Advice',
              icon: Icons.favorite,
              color: Colors.pinkAccent,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const CrushCoachScreen()),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            height: 180,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: Colors.white.withOpacity(0.1)),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  color.withOpacity(0.2),
                  Colors.transparent,
                ],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: color, size: 28),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: Colors.white60,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSmartPlannersSection() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          _buildCompactCard(
            title: 'Date Planner',
            icon: Icons.wine_bar_rounded,
            color: Colors.orangeAccent,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const DatePlannerScreen()),
              );
            },
          ),
          const SizedBox(width: 15),
          _buildCompactCard(
            title: 'Gift Planner',
            icon: Icons.card_giftcard_rounded,
            color: Colors.purpleAccent,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const GiftPlannerScreen()),
              );
            },
          ),
          const SizedBox(width: 15),
          _buildCompactCard(
            title: 'Outfit Planner',
            icon: Icons.checkroom_rounded,
            color: Colors.tealAccent,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const OutfitGeneratorScreen()),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCompactCard({
    required String title,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 180,
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 15),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(25),
          border: Border.all(color: Colors.white.withOpacity(0.1)),
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildJourneySection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        mainAxisSpacing: 15,
        crossAxisSpacing: 15,
        childAspectRatio: 1.1,
        children: [
          _buildJourneyCard(
            title: 'Daily Arena',
            subtitle: '⚡ Challenges',
            icon: Icons.bolt_rounded,
            color: Colors.orangeAccent,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ChallengeDashboardScreen()),
              );
            },
          ),
          _buildJourneyCard(
            title: 'Vision Board',
            subtitle: '🎯 Our Goals',
            icon: Icons.track_changes_rounded,
            color: Colors.greenAccent,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const GoalsDashboardScreen()),
              );
            },
          ),
          _buildJourneyCard(
            title: 'Timeline',
            subtitle: '🎞️ Memories',
            icon: Icons.auto_awesome_motion_rounded,
            color: Colors.purpleAccent,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const RelationshipTimelineScreen()),
              );
            },
          ),
          _buildJourneyCard(
            title: 'Memory Vault',
            subtitle: '🗓️ Day 452',
            icon: Icons.auto_stories_rounded,
            color: Colors.pinkAccent,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const RelationshipOverviewScreen()),
              );
            },
          ),
          _buildJourneyCard(
            title: 'Private Vault',
            subtitle: '🔐 Secure Storage',
            icon: Icons.lock_person_rounded,
            color: Colors.cyanAccent,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const PrivateMemoriesScreen()),
              );
            },
          ),
          _buildJourneyCard(
            title: 'Analytics',
            subtitle: '📈 91% Health',
            icon: Icons.insights_rounded,
            color: Colors.blueAccent,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const RelationshipHealthScreen()),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildJourneyCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(25),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(25),
              border: Border.all(color: Colors.white.withOpacity(0.1)),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [color.withOpacity(0.1), Colors.transparent],
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: color, size: 30),
                const SizedBox(height: 12),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
                ),
                Text(
                  subtitle,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white54, fontSize: 10),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHealingSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const RecoveryDashboardScreen()),
          );
        },
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            gradient: LinearGradient(
              colors: [
                const Color(0xFF004D40).withOpacity(0.4),
                const Color(0xFF01579B).withOpacity(0.2),
              ],
            ),
            border: Border.all(color: Colors.white.withOpacity(0.1)),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.heart_broken_rounded, color: Colors.tealAccent, size: 28),
              ),
              const SizedBox(width: 20),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Breakup Recovery',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Your Safe Space for Healing',
                      style: TextStyle(color: Colors.white60, fontSize: 13),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, color: Colors.white24, size: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNavBar() {
    return Container(
      margin: const EdgeInsets.fromLTRB(24, 0, 24, 30),
      height: 70,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(35),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(35),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildNavItem(index: 0, icon: Icons.home_rounded, label: 'Home'),
              _buildNavItem(index: 1, icon: Icons.chat_bubble_outline_rounded, label: 'Chat'),
              _buildNavItem(index: 2, icon: Icons.calendar_today_rounded, label: 'Calendar'),
              _buildNavItem(index: 3, icon: Icons.person_outline_rounded, label: 'Profile'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({required int index, required IconData icon, required String label}) {
    bool isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedIndex = index),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: isSelected ? Colors.pinkAccent : Colors.white60,
            size: 26,
          ),
          if (isSelected)
            Container(
              margin: const EdgeInsets.only(top: 4),
              width: 4,
              height: 4,
              decoration: const BoxDecoration(
                color: Colors.pinkAccent,
                shape: BoxShape.circle,
              ),
            ),
        ],
      ),
    );
  }
}
