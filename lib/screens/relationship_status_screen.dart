import 'dart:ui';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:lovemate_ai/screens/interests_screen.dart';
import 'package:lovemate_ai/widgets/particle_engine.dart';
import 'package:lovemate_ai/constants/api_constants.dart';

class RelationshipStatusScreen extends StatefulWidget {
  final String token;
  final String name;
  final int age;
  final String gender;

  const RelationshipStatusScreen({
    super.key,
    required this.token,
    required this.name,
    required this.age,
    required this.gender,
  });

  @override
  State<RelationshipStatusScreen> createState() => _RelationshipStatusScreenState();
}

class _RelationshipStatusScreenState extends State<RelationshipStatusScreen> {
  String? _selectedStatus;
  bool _isLoading = false;

  final List<String> _statuses = [
    'Single',
    'Talking Stage',
    'Dating',
    'Relationship',
    'Married',
    'Complicated',
    'Recently Broke Up',
  ];

  Future<void> _continue() async {
    if (_selectedStatus == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a status')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final payload = {
        'relationshipStatus': _selectedStatus,
      };

      print('--- SENDING RELATIONSHIP STATUS ---');
      print(jsonEncode(payload));

      final response = await http.post(
        Uri.parse(ApiConstants.completeOnboarding),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${widget.token}',
        },
        body: jsonEncode(payload),
      );

      print('--- API RESPONSE (RELATIONSHIP STATUS) ---');
      print(response.body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        if (mounted) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => InterestsScreen(
                token: widget.token,
                name: widget.name,
                age: widget.age,
                gender: widget.gender,
                relationshipStatus: _selectedStatus!,
              ),
            ),
          );
        }
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Update failed')));
        }
      }
    } catch (e) {
      print('Error: $e');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F1A),
      body: Stack(
        children: [
          const DynamicParticleEngine(),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  const Color(0xFF0F0F1A),
                  const Color(0xFF4A0E2E).withOpacity(0.7),
                  const Color(0xFF1A0B2E),
                ],
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 28),
                    child: Column(
                      children: [
                        const SizedBox(height: 20),
                        ShaderMask(
                          shaderCallback: (bounds) => const LinearGradient(
                            colors: [Colors.white, Color(0xFFFF80AB), Colors.pinkAccent],
                          ).createShader(bounds),
                          child: const Text(
                            'Your Status',
                            style: TextStyle(
                              fontSize: 36,
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                              letterSpacing: 1.5,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'What is your current relationship status?',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white.withOpacity(0.6),
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                        const SizedBox(height: 40),

                        ClipRRect(
                          borderRadius: BorderRadius.circular(35),
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                            child: Container(
                              padding: const EdgeInsets.all(25),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.04),
                                borderRadius: BorderRadius.circular(35),
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.12),
                                  width: 1.5,
                                ),
                              ),
                              child: Column(
                                children: [
                                  ..._statuses.map((status) => _buildStatusOption(status)),
                                  const SizedBox(height: 30),
                                  _buildTactileButton(
                                    text: _isLoading ? 'SAVING...' : 'CONTINUE',
                                    onPressed: _isLoading ? () {} : _continue,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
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

  Widget _buildStatusOption(String status) {
    bool isSelected = _selectedStatus == status;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedStatus = status;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.only(bottom: 12),
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
        decoration: BoxDecoration(
          color: isSelected ? Colors.pinkAccent.withOpacity(0.15) : Colors.white.withOpacity(0.03),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? Colors.pinkAccent : Colors.white.withOpacity(0.1),
            width: 1.5,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(status, style: TextStyle(color: isSelected ? Colors.white : Colors.white70, fontSize: 16)),
            if (isSelected) const Icon(Icons.check_circle, color: Colors.pinkAccent, size: 22),
          ],
        ),
      ),
    );
  }

  Widget _buildTactileButton({required String text, required VoidCallback onPressed}) {
    return Container(
      width: double.infinity,
      height: 60,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: const LinearGradient(colors: [Color(0xFFFF4081), Color(0xFFC2185B)]),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(30),
          child: Center(child: Text(text, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Colors.white))),
        ),
      ),
    );
  }
}
