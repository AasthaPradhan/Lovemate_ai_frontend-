import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:lovemate_ai/screens/date_ar_planner_screen.dart';
import 'package:lovemate_ai/widgets/particle_engine.dart';

class DatePlanResultScreen extends StatefulWidget {
  final Map<String, dynamic> requestData;

  const DatePlanResultScreen({super.key, required this.requestData});

  @override
  State<DatePlanResultScreen> createState() => _DatePlanResultScreenState();
}

class _DatePlanResultScreenState extends State<DatePlanResultScreen> {
  bool _isLoading = true;
  Map<String, dynamic>? _planDetails;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _fetchAIPlan();
  }

  Future<void> _fetchAIPlan() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? token = prefs.getString('token');

      print("🚀 [API REQUEST] POST http://192.168.1.6:5000/api/date/generate");
      print("📦 [REQUEST BODY]: ${jsonEncode(widget.requestData)}");
      print("🔑 [AUTH TOKEN]: ${token ?? 'NULL'}");
      
      final response = await http.post(
        Uri.parse('http://192.168.1.6:5000/api/date/generate'),
        headers: {
          'Content-Type': 'application/json',
          if (token != null) 'Authorization': 'Bearer $token',
        },
        body: jsonEncode(widget.requestData),
      );

      print("📡 [API RESPONSE] STATUS: ${response.statusCode}");
      print("📦 [RESPONSE BODY]: ${response.body}");

      if (response.statusCode == 201 || response.statusCode == 200) {
        final data = jsonDecode(response.body);
        setState(() {
          if (data['plan'] != null && data['plan']['planDetails'] != null) {
            _planDetails = data['plan']['planDetails'];
          } else {
            _planDetails = data['planDetails'] ?? data;
          }
          _isLoading = false;
        });
      } else {
        setState(() {
          _errorMessage = "Failed to generate plan (${response.statusCode})";
          _isLoading = false;
        });
      }
    } catch (e) {
      print("❌ [API ERROR]: $e");
      setState(() {
        _errorMessage = "Connection error. Make sure backend is running at http://192.168.1.6:5000";
        _isLoading = false;
      });
    }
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
                _buildHeader(context),
                Expanded(
                  child: _isLoading
                      ? _buildLoadingState()
                      : _errorMessage != null
                          ? _buildErrorState()
                          : _buildPlanContent(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(color: Colors.pinkAccent),
          const SizedBox(height: 20),
          Text(
            "AI is crafting your perfect date in ${widget.requestData['city']}...",
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white70, fontSize: 16),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, color: Colors.redAccent, size: 60),
            const SizedBox(height: 20),
            Text(
              _errorMessage ?? "Something went wrong",
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white, fontSize: 18),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _isLoading = true;
                  _errorMessage = null;
                });
                _fetchAIPlan();
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.pinkAccent),
              child: const Text("Try Again"),
            ),
            const SizedBox(height: 10),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Go Back", style: TextStyle(color: Colors.white54)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlanContent() {
    final place = _planDetails?['place'] ?? {};
    final budget = _planDetails?['budgetBreakdown'] ?? {};
    final food = _planDetails?['food'] ?? [];
    final timeline = _planDetails?['timeline'] ?? [];

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          Text(
            "Your AI-Curated\nDate in ${widget.requestData['city']}",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 30),
          _buildAICard(
            title: "WHERE TO GO",
            content: "${place['name'] ?? 'Mystery Location'}\n${place['description'] ?? place['address'] ?? 'A special spot curated for you.'}",
            icon: Icons.location_on_rounded,
            color: Colors.orangeAccent,
          ),
          _buildAICard(
            title: "WHAT TO EAT",
            content: food.isNotEmpty ? food.join(", ") : "Special curated menu items",
            icon: Icons.restaurant_rounded,
            color: Colors.pinkAccent,
          ),
          _buildAICard(
            title: "BUDGET ESTIMATE",
            content: "Total: ₹${budget['total'] ?? widget.requestData['budget']}\n(Dinner: ₹${budget['dinner'] ?? '-'} + Travel: ₹${budget['travel'] ?? '-'} + Gift: ₹${budget['gift'] ?? '-'})",
            icon: Icons.account_balance_wallet_rounded,
            color: Colors.greenAccent,
          ),
          _buildAICard(
            title: "GIFT IDEA",
            content: _planDetails?['gift'] ?? "A small meaningful souvenir.",
            icon: Icons.card_giftcard_rounded,
            color: Colors.purpleAccent,
          ),
          _buildAICard(
            title: "OUTFIT GUIDE",
            content: _planDetails?['outfit'] ?? "Semi-formal / Smart Casual.",
            icon: Icons.checkroom_rounded,
            color: Colors.cyanAccent,
          ),
          const SizedBox(height: 30),
          const Text(
            "TIMELINE FLOW",
            style: TextStyle(color: Colors.pinkAccent, fontSize: 12, fontWeight: FontWeight.w900, letterSpacing: 2),
          ),
          const SizedBox(height: 20),
          if (timeline.isNotEmpty)
            _buildTimeline(timeline)
          else
            const Text("Timeline is being optimized...", style: TextStyle(color: Colors.white54)),
          const SizedBox(height: 40),
          _buildMapWidget(context),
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

  Widget _buildHeader(BuildContext context) {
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
            "AI PLANNING AGENT",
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

  Widget _buildAICard({required String title, required String content, required IconData icon, required Color color}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.04),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: color.withOpacity(0.2)),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [color.withOpacity(0.05), Colors.transparent],
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 1.5),
                ),
                const SizedBox(height: 8),
                Text(
                  content,
                  style: const TextStyle(color: Colors.white, fontSize: 14, height: 1.5, fontWeight: FontWeight.w300),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeline(List<dynamic> timeline) {
    return Column(
      children: timeline.asMap().entries.map((entry) {
        int idx = entry.key;
        var item = entry.value;
        return _buildTimelineItem(
          time: item['time'] ?? '--:--',
          title: item['activity'] ?? 'Activity',
          location: item['location'] ?? "", 
          isFirst: idx == 0,
          isLast: idx == timeline.length - 1,
        );
      }).toList(),
    );
  }

  Widget _buildTimelineItem({
    required String time,
    required String title,
    required String location,
    bool isFirst = false,
    bool isLast = false,
  }) {
    return IntrinsicHeight(
      child: Row(
        children: [
          Column(
            children: [
              Container(
                width: 14,
                height: 14,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.pinkAccent,
                  boxShadow: [
                    BoxShadow(color: Colors.pinkAccent.withOpacity(0.5), blurRadius: 8),
                  ],
                ),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.pinkAccent,
                          Colors.pinkAccent.withOpacity(0.1),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 25),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  time,
                  style: const TextStyle(color: Colors.pinkAccent, fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 1),
                ),
                const SizedBox(height: 5),
                Text(
                  title,
                  style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                ),
                if (location.isNotEmpty)
                  Text(
                    location,
                    style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 13),
                  ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMapWidget(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const DateARPlannerScreen()));
      },
      child: Container(
        height: 180,
        margin: const EdgeInsets.only(bottom: 40),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(35),
          border: Border.all(color: Colors.white.withOpacity(0.1)),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(35),
          child: Stack(
            children: [
              Container(color: const Color(0xFF12121A)),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      const Color(0xFF0F0F1A).withOpacity(0.8),
                    ],
                  ),
                ),
              ),
              Positioned(
                bottom: 20,
                left: 20,
                right: 20,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Interactive Route Map", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        Text("LoveMate Dark Theme", style: TextStyle(color: Colors.white54, fontSize: 10)),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(colors: [Colors.pinkAccent, Colors.purpleAccent]),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(color: Colors.pinkAccent.withOpacity(0.3), blurRadius: 10)
                        ],
                      ),
                      child: const Text("AR RADAR", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 10)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
