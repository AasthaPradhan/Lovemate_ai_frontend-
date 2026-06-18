import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lovemate_ai/screens/date_plan_result_screen.dart';
import 'package:lovemate_ai/widgets/particle_engine.dart';

class DatePlannerScreen extends StatefulWidget {
  const DatePlannerScreen({super.key});

  @override
  State<DatePlannerScreen> createState() => _DatePlannerScreenState();
}

class _DatePlannerScreenState extends State<DatePlannerScreen> {
  double _budgetLevel = 1.0; // 0: Casual, 1: Premium, 2: Luxury
  String _selectedDateType = 'Dinner';
  String _selectedVibe = 'Light & Fun';
  String _selectedStatus = 'Dating';
  String _selectedTime = 'Evening';
  bool _isManualCity = false;
  bool _isDetectingLocation = false;
  final TextEditingController _cityController = TextEditingController();

  final List<Map<String, dynamic>> _dateTypes = [
    {'label': 'Coffee', 'icon': Icons.coffee_rounded},
    {'label': 'Dinner', 'icon': Icons.wine_bar_rounded},
    {'label': 'Adventure', 'icon': Icons.explore_rounded},
    {'label': 'Movie', 'icon': Icons.movie_creation_rounded},
  ];

  final List<String> _vibes = ['Light & Fun', 'Deep & Serious', 'High Energy'];
  final List<String> _statuses = ['Dating', 'Married', 'Crush', 'Long Distance'];
  final List<String> _times = ['Morning', 'Afternoon', 'Evening', 'Night'];
  final List<String> _trendingCities = ['Mumbai', 'Delhi', 'Bangalore', 'Goa', 'Jamshedpur', 'Kolkata'];

  @override
  void dispose() {
    _cityController.dispose();
    super.dispose();
  }

  void _simulateLocationDetection() {
    setState(() {
      _isDetectingLocation = true;
      _isManualCity = false;
    });
    
    // Simulate API delay
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        setState(() {
          _isDetectingLocation = false;
          _cityController.text = "Mumbai (Current)";
        });
      }
    });
  }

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
                          'The Selection\nLounge',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 36,
                            fontWeight: FontWeight.w900,
                            letterSpacing: -1,
                          ),
                        ),
                        const SizedBox(height: 40),
                        _buildSectionLabel("SELECT BUDGET TIER"),
                        _buildBudgetSlider(),
                        const SizedBox(height: 35),
                        _buildSectionLabel("📍 PLANNING FOR"),
                        _buildLocationSelector(),
                        const SizedBox(height: 20),
                        _buildCitySearch(),
                        const SizedBox(height: 35),
                        _buildSectionLabel("RELATIONSHIP STATUS"),
                        _buildHorizontalSelector(_statuses, _selectedStatus, (val) => setState(() => _selectedStatus = val)),
                        const SizedBox(height: 35),
                        _buildSectionLabel("PREFERRED TIME"),
                        _buildHorizontalSelector(_times, _selectedTime, (val) => setState(() => _selectedTime = val)),
                        const SizedBox(height: 35),
                        _buildSectionLabel("DATE TYPE"),
                        const SizedBox(height: 15),
                        _buildDateTypeChips(),
                        const SizedBox(height: 35),
                        _buildSectionLabel("THE VIBE"),
                        const SizedBox(height: 15),
                        _buildVibeSelector(),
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

  Widget _buildHorizontalSelector(List<String> items, String selectedValue, Function(String) onSelect) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: items.map((item) {
          bool isSelected = selectedValue == item;
          return GestureDetector(
            onTap: () {
              HapticFeedback.lightImpact();
              onSelect(item);
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.only(right: 12),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              decoration: BoxDecoration(
                color: isSelected ? Colors.pinkAccent.withOpacity(0.1) : Colors.white.withOpacity(0.03),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: isSelected ? Colors.pinkAccent : Colors.white.withOpacity(0.05),
                ),
              ),
              child: Text(
                item,
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.white38,
                  fontSize: 12,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
          );
        }).toList(),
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
            'AI CONCIERGE',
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

  Widget _buildBudgetSlider() {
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
            overlayShape: const RoundSliderOverlayShape(overlayRadius: 20),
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
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildBudgetLabel("₹ Casual", _budgetLevel == 0),
              _buildBudgetLabel("₹₹ Premium", _budgetLevel == 1),
              _buildBudgetLabel("₹₹₹ Luxury", _budgetLevel == 2),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBudgetLabel(String text, bool active) {
    return Text(
      text,
      style: TextStyle(
        color: active ? Colors.white : Colors.white24,
        fontSize: 10,
        fontWeight: active ? FontWeight.bold : FontWeight.normal,
      ),
    );
  }

  Widget _buildLocationSelector() {
    return Row(
      children: [
        _buildLocationOption(
          "Current Location",
          Icons.my_location_rounded,
          !_isManualCity,
          _simulateLocationDetection,
        ),
        const SizedBox(width: 12),
        _buildLocationOption(
          "Choose City",
          Icons.map_rounded,
          _isManualCity,
          () => setState(() {
            _isManualCity = true;
            _cityController.clear();
          }),
        ),
      ],
    );
  }

  Widget _buildLocationOption(String label, IconData icon, bool active, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          HapticFeedback.lightImpact();
          onTap();
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: active ? Colors.pinkAccent.withOpacity(0.1) : Colors.white.withOpacity(0.03),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: active ? Colors.pinkAccent : Colors.white.withOpacity(0.05),
              width: active ? 1.5 : 1,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (_isDetectingLocation && label == "Current Location")
                const SizedBox(
                  width: 12,
                  height: 12,
                  child: CircularProgressIndicator(strokeWidth: 2, color: Colors.pinkAccent),
                )
              else
                Icon(icon, size: 16, color: active ? Colors.pinkAccent : Colors.white38),
              const SizedBox(width: 8),
              Text(
                _isDetectingLocation && label == "Current Location" ? "Detecting..." : label,
                style: TextStyle(
                  color: active ? Colors.white : Colors.white38,
                  fontSize: 11,
                  fontWeight: active ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCitySearch() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.03),
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.white.withOpacity(0.05)),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: TextField(
                controller: _cityController,
                style: const TextStyle(color: Colors.white),
                onChanged: (val) {
                  if (!_isManualCity) setState(() => _isManualCity = true);
                },
                decoration: InputDecoration(
                  hintText: "Enter Destination City...",
                  hintStyle: TextStyle(color: Colors.white.withOpacity(0.2), fontSize: 14),
                  prefixIcon: const Icon(Icons.search, color: Colors.pinkAccent, size: 20),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 15),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          child: Row(
            children: _trendingCities.map((city) {
              return GestureDetector(
                onTap: () {
                  HapticFeedback.lightImpact();
                  setState(() {
                    _cityController.text = city;
                    _isManualCity = true;
                  });
                },
                child: Container(
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.pinkAccent.withOpacity(0.2)),
                  ),
                  child: Text(
                    city,
                    style: const TextStyle(color: Colors.pinkAccent, fontSize: 10),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildDateTypeChips() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: _dateTypes.map((type) {
          bool isSelected = _selectedDateType == type['label'];
          return GestureDetector(
            onTap: () {
              HapticFeedback.lightImpact();
              setState(() => _selectedDateType = type['label']);
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.only(right: 15),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: BoxDecoration(
                color: isSelected ? Colors.pinkAccent.withOpacity(0.1) : Colors.white.withOpacity(0.03),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                  color: isSelected ? Colors.pinkAccent : Colors.white.withOpacity(0.05),
                  width: isSelected ? 1.5 : 1,
                ),
                boxShadow: isSelected ? [BoxShadow(color: Colors.pinkAccent.withOpacity(0.3), blurRadius: 10)] : [],
              ),
              child: Row(
                children: [
                  Icon(
                    type['icon'],
                    size: 18,
                    color: isSelected ? Colors.pinkAccent : Colors.white38,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    type['label'],
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.white54,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildVibeSelector() {
    return Row(
      children: _vibes.map((vibe) {
        bool isSelected = _selectedVibe == vibe;
        return Expanded(
          child: GestureDetector(
            onTap: () {
              HapticFeedback.lightImpact();
              setState(() => _selectedVibe = vibe);
            },
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: isSelected ? Colors.white.withOpacity(0.05) : Colors.transparent,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: isSelected ? Colors.pinkAccent.withOpacity(0.5) : Colors.transparent),
              ),
              child: Center(
                child: Text(
                  vibe,
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.white38,
                    fontSize: 11,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ),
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
        
        int budget;
        if (_budgetLevel == 0) {
          budget = 1000;
        } else if (_budgetLevel == 1) {
          budget = 3000;
        } else {
          budget = 5000;
        }

        String finalCity = _cityController.text.trim();
        if (finalCity.isEmpty) finalCity = "Mumbai";
        finalCity = finalCity.replaceAll(" (Current)", "");

        final requestData = {
          "budget": budget,
          "dateType": _selectedDateType,
          "city": finalCity,
          "relationshipStatus": _selectedStatus,
          "interests": [_selectedVibe, "Music", "Food"],
          "preferredTime": _selectedTime,
        };

        Navigator.push(
          context, 
          MaterialPageRoute(
            builder: (context) => DatePlanResultScreen(requestData: requestData)
          ),
        );
      },
      child: Container(
        width: double.infinity,
        height: 60,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Colors.pinkAccent, Colors.purpleAccent],
          ),
          borderRadius: BorderRadius.circular(15),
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
            'DESIGN MY ITINERARY',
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
