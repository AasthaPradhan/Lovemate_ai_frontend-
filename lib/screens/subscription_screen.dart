import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:lovemate_ai/widgets/particle_engine.dart';

class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  int _selectedPlanIndex = 1; // Default to Premium

  final List<Map<String, dynamic>> _plans = [
    {
      'name': 'Free',
      'price': '₹0',
      'period': 'Forever',
      'color': Colors.grey,
      'features': ['Basic AI Chat', 'Limited Goals', 'Standard Themes'],
    },
    {
      'name': 'Premium',
      'price': '₹499',
      'period': 'per month',
      'color': Colors.pinkAccent,
      'features': ['Unlimited AI Support', 'Crush Coach Pro', 'Timeline Storage', 'Advanced Analytics'],
    },
    {
      'name': 'Elite',
      'price': '₹999',
      'period': 'per month',
      'color': Colors.amberAccent,
      'features': ['All Premium Features', 'Priority AI Response', 'Love DNA Insights', 'Exclusive Couples Quests'],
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
                      children: [
                        const SizedBox(height: 20),
                        _buildHeroSection(),
                        const SizedBox(height: 40),
                        ..._plans.asMap().entries.map((entry) => _buildPlanCard(entry.key, entry.value)).toList(),
                        const SizedBox(height: 40),
                        _buildSubscribeButton(),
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
            'UPGRADE PLAN',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              letterSpacing: 3,
              fontSize: 14,
            ),
          ),
          const SizedBox(width: 48),
        ],
      ),
    );
  }

  Widget _buildHeroSection() {
    return Column(
      children: [
        const Icon(Icons.auto_awesome, color: Colors.amberAccent, size: 60),
        const SizedBox(height: 20),
        const Text(
          "Unlock Unlimited Love",
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 10),
        Text(
          "Take your relationship to the next level with our premium features.",
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 16),
        ),
      ],
    );
  }

  Widget _buildPlanCard(int index, Map<String, dynamic> plan) {
    bool isSelected = _selectedPlanIndex == index;
    Color color = plan['color'];

    return GestureDetector(
      onTap: () => setState(() => _selectedPlanIndex = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.only(bottom: 20),
        padding: const EdgeInsets.all(25),
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.1) : Colors.white.withOpacity(0.04),
          borderRadius: BorderRadius.circular(35),
          border: Border.all(
            color: isSelected ? color : Colors.white.withOpacity(0.1),
            width: 2,
          ),
          boxShadow: isSelected ? [BoxShadow(color: color.withOpacity(0.2), blurRadius: 20)] : [],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  plan['name'],
                  style: TextStyle(color: isSelected ? color : Colors.white70, fontSize: 24, fontWeight: FontWeight.bold),
                ),
                if (isSelected) Icon(Icons.check_circle, color: color),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(plan['price'], style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w900)),
                const SizedBox(width: 5),
                Text(plan['period'], style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 14)),
              ],
            ),
            const SizedBox(height: 20),
            const Divider(color: Colors.white10),
            const SizedBox(height: 10),
            ... (plan['features'] as List<String>).map((feature) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: Row(
                children: [
                  Icon(Icons.done, color: isSelected ? color : Colors.white38, size: 16),
                  const SizedBox(width: 10),
                  Text(feature, style: TextStyle(color: isSelected ? Colors.white : Colors.white54, fontSize: 13)),
                ],
              ),
            )).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildSubscribeButton() {
    Color selectedColor = _plans[_selectedPlanIndex]['color'];
    return Container(
      width: double.infinity,
      height: 65,
      decoration: BoxDecoration(
        color: selectedColor == Colors.grey ? Colors.white : selectedColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: (selectedColor == Colors.grey ? Colors.white : selectedColor).withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 10)),
        ],
      ),
      child: Center(
        child: Text(
          "ACTIVATE ${_plans[_selectedPlanIndex]['name'].toUpperCase()}",
          style: const TextStyle(color: Colors.black, fontWeight: FontWeight.w900, letterSpacing: 2),
        ),
      ),
    );
  }
}
