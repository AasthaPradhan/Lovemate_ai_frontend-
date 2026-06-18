import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lovemate_ai/screens/gift_suggestions_screen.dart';
import 'package:lovemate_ai/widgets/particle_engine.dart';

class GiftPlannerScreen extends StatefulWidget {
  const GiftPlannerScreen({super.key});

  @override
  State<GiftPlannerScreen> createState() => _GiftPlannerScreenState();
}

class _GiftPlannerScreenState extends State<GiftPlannerScreen> {
  double _budgetLevel = 1.0; // 0: Thoughtful, 1: Premium, 2: Ultra-Luxe
  String _selectedGender = 'Female';
  String _relationshipStage = 'Dating';
  final List<String> _selectedInterests = [];

  final List<Map<String, dynamic>> _interests = [
    {'label': 'Bookworm', 'icon': '📚'},
    {'label': 'Music Lover', 'icon': '🎧'},
    {'label': 'Fashionista', 'icon': '💄'},
    {'label': 'Traveler', 'icon': '✈️'},
    {'label': 'Fitness Freak', 'icon': '🏋️‍♂️'},
    {'label': 'Gamer', 'icon': '🎮'},
    {'label': 'Artistic', 'icon': '🎨'},
    {'label': 'Chef', 'icon': '🍳'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F1A),
      body: Stack(
        children: [
          const DynamicParticleEngine(),
          _buildGradientBackground(),
          SafeArea(
            child: Column(
              children: [
                _buildAppBar(),
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 10),
                        const Text(
                          'The Gift\nConcierge',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 36,
                            fontWeight: FontWeight.w900,
                            letterSpacing: -1,
                          ),
                        ),
                        const SizedBox(height: 40),
                        _buildSectionLabel("SELECT BUDGET TIER"),
                        _buildBudgetScale(),
                        const SizedBox(height: 40),
                        _buildSectionLabel("PARTNER DETAILS"),
                        _buildPartnerSelection(),
                        const SizedBox(height: 20),
                        _buildStageDropdown(),
                        const SizedBox(height: 40),
                        _buildSectionLabel("INTERESTS & PASSIONS"),
                        _buildInterestGrid(),
                        const SizedBox(height: 50),
                        _buildGenerateButton(),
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

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, color: Colors.pinkAccent, size: 20),
            onPressed: () => Navigator.pop(context),
          ),
          const Text(
            'AI GIFT PLANNER',
            style: TextStyle(
              color: Colors.pinkAccent,
              fontWeight: FontWeight.w900,
              letterSpacing: 4,
              fontSize: 12,
            ),
          ),
          const SizedBox(width: 40),
        ],
      ),
    );
  }

  Widget _buildSectionLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Text(
        text,
        style: TextStyle(
          color: Colors.pinkAccent.withOpacity(0.8),
          fontSize: 11,
          letterSpacing: 2,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }

  Widget _buildBudgetScale() {
    return Column(
      children: [
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            trackHeight: 2,
            activeTrackColor: Colors.pinkAccent,
            inactiveTrackColor: Colors.white10,
            thumbColor: Colors.white,
            overlayColor: Colors.pinkAccent.withOpacity(0.2),
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8),
          ),
          child: Slider(
            value: _budgetLevel,
            min: 0,
            max: 2,
            divisions: 2,
            onChanged: (value) {
              if (value != _budgetLevel) {
                HapticFeedback.mediumImpact();
                setState(() => _budgetLevel = value);
              }
            },
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Thoughtful (₹)", style: TextStyle(color: Colors.white38, fontSize: 10)),
              Text("Premium (₹₹)", style: TextStyle(color: Colors.white38, fontSize: 10)),
              Text("Ultra-Luxe (₹₹₹)", style: TextStyle(color: Colors.white38, fontSize: 10)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPartnerSelection() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildGenderAvatar('Male', Icons.male_rounded),
        _buildGenderAvatar('Female', Icons.female_rounded),
        _buildGenderAvatar('Other', Icons.transgender_rounded),
      ],
    );
  }

  Widget _buildGenderAvatar(String label, IconData icon) {
    bool isSelected = _selectedGender == label;
    return GestureDetector(
      onTap: () => setState(() => _selectedGender = label),
      child: Column(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isSelected ? Colors.pinkAccent.withOpacity(0.1) : Colors.white.withOpacity(0.03),
              border: Border.all(
                color: isSelected ? Colors.pinkAccent : Colors.white.withOpacity(0.05),
                width: 1.5,
              ),
              boxShadow: isSelected ? [BoxShadow(color: Colors.pinkAccent.withOpacity(0.3), blurRadius: 15)] : [],
            ),
            child: Icon(icon, color: isSelected ? Colors.pinkAccent : Colors.white24, size: 28),
          ),
          const SizedBox(height: 8),
          Text(label, style: TextStyle(color: isSelected ? Colors.white : Colors.white24, fontSize: 10)),
        ],
      ),
    );
  }

  Widget _buildStageDropdown() {
    return Container(
      margin: const EdgeInsets.only(top: 20),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.03),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _relationshipStage,
          dropdownColor: const Color(0xFF1A1A2E),
          style: const TextStyle(color: Colors.white, fontSize: 14),
          icon: const Icon(Icons.keyboard_arrow_down_rounded, color: Colors.pinkAccent),
          isExpanded: true,
          items: ['Crush', 'Dating', 'Relationship', 'Married'].map((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(value),
            );
          }).toList(),
          onChanged: (newValue) {
            setState(() => _relationshipStage = newValue!);
          },
        ),
      ),
    );
  }

  Widget _buildInterestGrid() {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: _interests.map((interest) {
        bool isSelected = _selectedInterests.contains(interest['label']);
        return GestureDetector(
          onTap: () {
            HapticFeedback.selectionClick();
            setState(() {
              if (isSelected) {
                _selectedInterests.remove(interest['label']);
              } else {
                _selectedInterests.add(interest['label']);
              }
            });
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              gradient: isSelected
                  ? const LinearGradient(colors: [Colors.pinkAccent, Colors.purpleAccent])
                  : null,
              color: isSelected ? null : Colors.white.withOpacity(0.03),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isSelected ? Colors.pinkAccent : Colors.white.withOpacity(0.1),
              ),
              boxShadow: isSelected ? [BoxShadow(color: Colors.pinkAccent.withOpacity(0.3), blurRadius: 10)] : [],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(interest['icon'], style: const TextStyle(fontSize: 16)),
                const SizedBox(width: 8),
                Text(
                  interest['label'],
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.white70,
                    fontSize: 12,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildGenerateButton() {
    return GestureDetector(
      onTap: () {
        HapticFeedback.heavyImpact();
        Navigator.push(context, MaterialPageRoute(builder: (context) => const GiftSuggestionsScreen()));
      },
      child: Container(
        width: double.infinity,
        height: 60,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Colors.pinkAccent, Colors.purpleAccent],
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.pinkAccent.withOpacity(0.3),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: const Center(
          child: Text(
            'CURATE AI GIFTS',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              letterSpacing: 2,
            ),
          ),
        ),
      ),
    );
  }
}
