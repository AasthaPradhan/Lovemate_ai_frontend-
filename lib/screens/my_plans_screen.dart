import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:lovemate_ai/widgets/particle_engine.dart';

class MyPlansScreen extends StatefulWidget {
  const MyPlansScreen({super.key});

  @override
  State<MyPlansScreen> createState() => _MyPlansScreenState();
}

class _MyPlansScreenState extends State<MyPlansScreen> {
  bool _isLoading = true;
  List<dynamic> _plans = [];
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _fetchMyPlans();
  }

  Future<void> _fetchMyPlans() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? token = prefs.getString('token');

      print("🚀 Fetching My Plans from: http://192.168.1.6:5000/api/date/my-plans");
      
      final response = await http.get(
        Uri.parse('http://192.168.1.6:5000/api/date/my-plans'),
        headers: {
          'Content-Type': 'application/json',
          if (token != null) 'Authorization': 'Bearer $token',
        },
      );

      print("📡 My Plans Response Status: ${response.statusCode}");
      print("📦 My Plans Response Body: ${response.body}");

      if (response.statusCode == 200) {
        setState(() {
          _plans = jsonDecode(response.body);
          _isLoading = false;
        });
      } else {
        setState(() {
          _errorMessage = "Failed to load plans (${response.statusCode})";
          _isLoading = false;
        });
      }
    } catch (e) {
      print("❌ My Plans Error: $e");
      setState(() {
        _errorMessage = "Connection error. Make sure backend is running.";
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F1A),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text("AI PLANNING HISTORY", style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, letterSpacing: 2)),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          const DynamicParticleEngine(),
          _isLoading
              ? const Center(child: CircularProgressIndicator(color: Colors.pinkAccent))
              : _errorMessage != null
                  ? Center(child: Text(_errorMessage!, style: const TextStyle(color: Colors.white)))
                  : _plans.isEmpty
                      ? const Center(child: Text("No plans generated yet", style: TextStyle(color: Colors.white54)))
                      : ListView.builder(
                          padding: const EdgeInsets.all(20),
                          itemCount: _plans.length,
                          itemBuilder: (context, index) {
                            final plan = _plans[index];
                            final details = plan['planDetails'];
                            return Container(
                              margin: const EdgeInsets.only(bottom: 15),
                              padding: const EdgeInsets.all(15),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.05),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(color: Colors.pinkAccent.withOpacity(0.2)),
                              ),
                              child: ListTile(
                                title: Text(details['place']['name'] ?? "Date Plan", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                                subtitle: Text("${plan['inputs']['city']} • ${plan['inputs']['dateType']}", style: const TextStyle(color: Colors.white54)),
                                trailing: const Icon(Icons.arrow_forward_ios, color: Colors.pinkAccent, size: 16),
                              ),
                            );
                          },
                        ),
        ],
      ),
    );
  }
}
