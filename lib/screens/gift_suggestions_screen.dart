import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:lovemate_ai/widgets/particle_engine.dart';

class GiftSuggestionsScreen extends StatefulWidget {
  const GiftSuggestionsScreen({super.key});

  @override
  State<GiftSuggestionsScreen> createState() => _GiftSuggestionsScreenState();
}

class _GiftSuggestionsScreenState extends State<GiftSuggestionsScreen> with TickerProviderStateMixin {
  bool _isAnalyzing = true;
  late PageController _pageController;
  int _currentIndex = 0;

  final List<Map<String, dynamic>> _gifts = [
    {
      'name': 'Tiffany T1 Ring',
      'brand': 'Tiffany & Co.',
      'price': '₹1,49,000',
      'match': 98,
      'image': 'https://images.unsplash.com/photo-1605100804763-247f67b3557e?q=80&w=2070&auto=format&fit=crop',
      'reason': 'Since she loves minimalist elegance and high-fashion, this iconic gold ring symbolizes a bold connection and timeless taste. It perfectly aligns with her personality archetype.',
    },
    {
      'name': 'Vinyl Record Player',
      'brand': 'Audio-Technica',
      'price': '₹37,000',
      'match': 92,
      'image': 'https://images.unsplash.com/photo-1539375665275-f9ad415ef9ac?q=80&w=2070&auto=format&fit=crop',
      'reason': 'Since he loves vintage aesthetics and music, this vinyl player perfectly balances sentiment and premium utility. A highly recommended choice for your current relationship stage.',
    },
    {
      'name': 'Silk Sleep Set',
      'brand': 'Lunya',
      'price': '₹20,000',
      'match': 89,
      'image': 'https://images.unsplash.com/photo-1520006403909-838d6b92c22e?q=80&w=2070&auto=format&fit=crop',
      'reason': 'For someone who values wellness and comfort, this pure mulberry silk set is the ultimate luxury for a restful night. Ideal for the "Acts of Service" love language.',
    },
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.85);

    // Start AI Curating animation
    Timer(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() => _isAnalyzing = false);
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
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
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 800),
              child: _isAnalyzing ? _buildAnalyzingState() : _buildSuggestionsState(),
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

  Widget _buildAnalyzingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              const SizedBox(
                width: 140,
                height: 140,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.pinkAccent),
                ),
              ),
              const Icon(Icons.auto_awesome, size: 60, color: Colors.pinkAccent),
            ],
          ),
          const SizedBox(height: 40),
          const Text(
            "AI GENETIC GIFT ANALYSIS",
            style: TextStyle(
              color: Colors.pinkAccent,
              fontSize: 12,
              fontWeight: FontWeight.w900,
              letterSpacing: 4,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            "Matching gifts with personality DNA...",
            style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _buildSuggestionsState() {
    return Column(
      children: [
        _buildHeader(),
        Expanded(
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: (index) => setState(() => _currentIndex = index),
            itemCount: _gifts.length,
            itemBuilder: (context, index) {
              return _buildGiftCard(_gifts[index], index == _currentIndex);
            },
          ),
        ),
        _buildPageIndicator(),
        const SizedBox(height: 40),
      ],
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
            "AI GIFT SELECTIONS",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              letterSpacing: 3,
              fontSize: 14,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.share_outlined, color: Colors.pinkAccent),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildGiftCard(Map<String, dynamic> gift, bool isSelected) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      margin: EdgeInsets.symmetric(
        horizontal: 10,
        vertical: isSelected ? 20 : 50,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(40),
        border: Border.all(
          color: Colors.pinkAccent.withOpacity(0.2),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            blurRadius: 30,
            offset: const Offset(0, 15),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(40),
        child: Stack(
          children: [
            // Image Section
            Positioned.fill(
              child: Column(
                children: [
                  Expanded(
                    flex: 6,
                    child: Stack(
                      children: [
                        Image.network(
                          gift['image'],
                          fit: BoxFit.cover,
                          width: double.infinity,
                        ),
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.black.withOpacity(0.2),
                                Colors.transparent,
                                Colors.black.withOpacity(0.8),
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          top: 25,
                          left: 25,
                          right: 25,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(colors: [Colors.pinkAccent, Colors.purpleAccent]),
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: Text(
                                  "${gift['match']}% MATCH",
                                  style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.w900, letterSpacing: 1),
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                decoration: BoxDecoration(
                                  color: Colors.black.withOpacity(0.6),
                                  borderRadius: BorderRadius.circular(15),
                                  border: Border.all(color: Colors.white10),
                                ),
                                child: Text(
                                  gift['price'],
                                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Positioned(
                          bottom: 20,
                          left: 25,
                          right: 25,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                gift['brand'].toUpperCase(),
                                style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1),
                              ),
                              Text(
                                gift['name'],
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 28,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Expanded(flex: 4, child: SizedBox()),
                ],
              ),
            ),
            // Glassmorphic Info Section
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              height: MediaQuery.of(context).size.height * 0.38,
              child: ClipRRect(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                  child: Container(
                    padding: const EdgeInsets.all(30),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.05),
                      border: Border(top: BorderSide(color: Colors.white.withOpacity(0.1))),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.auto_awesome, color: Colors.pinkAccent, size: 18),
                            const SizedBox(width: 10),
                            Text(
                              "AI SELECTION LOGIC",
                              style: TextStyle(color: Colors.pinkAccent.withOpacity(0.9), fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 2),
                            ),
                          ],
                        ),
                        const SizedBox(height: 15),
                        Expanded(
                          child: Text(
                            gift['reason'],
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.8),
                              fontSize: 14,
                              height: 1.5,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Row(
                          children: [
                            Expanded(
                              child: _buildActionButton(
                                "GET GIFT",
                                Colors.pinkAccent,
                                Colors.white,
                                Icons.shopping_bag_rounded,
                                isPrimary: true,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _buildActionButton(
                                "ADD NOTE",
                                Colors.white.withOpacity(0.08),
                                Colors.white,
                                Icons.edit_note_rounded,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(String label, Color bg, Color text, IconData icon, {bool isPrimary = false}) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        height: 55,
        decoration: BoxDecoration(
          color: bg,
          gradient: isPrimary ? const LinearGradient(colors: [Colors.pinkAccent, Color(0xFFC2185B)]) : null,
          borderRadius: BorderRadius.circular(18),
          boxShadow: isPrimary ? [
            BoxShadow(
              color: Colors.pinkAccent.withOpacity(0.3),
              blurRadius: 15,
              offset: const Offset(0, 5),
            )
          ] : null,
          border: isPrimary ? null : Border.all(color: Colors.white.withOpacity(0.1)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: text, size: 20),
            const SizedBox(width: 10),
            Text(
              label,
              style: TextStyle(color: text, fontWeight: FontWeight.w900, fontSize: 11, letterSpacing: 1),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPageIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(_gifts.length, (index) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: _currentIndex == index ? 24 : 8,
          height: 8,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            color: _currentIndex == index ? Colors.pinkAccent : Colors.white24,
          ),
        );
      }),
    );
  }
}
