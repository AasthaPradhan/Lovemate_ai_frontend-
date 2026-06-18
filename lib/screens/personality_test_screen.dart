import 'dart:ui';
import 'dart:convert';
import 'dart:developer' as dev;
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:lovemate_ai/screens/dashboard_screen.dart';
import 'package:lovemate_ai/widgets/particle_engine.dart';
import 'package:lovemate_ai/constants/api_constants.dart';

class PersonalityQuestion {
  final String category;
  final String question;
  final List<String> options;

  PersonalityQuestion({
    required this.category,
    required this.question,
    required this.options,
  });
}

class PersonalityTestScreen extends StatefulWidget {
  final String token;
  final String name;
  final int age;
  final String gender;
  final String relationshipStatus;
  final List<String> interests;

  const PersonalityTestScreen({
    super.key,
    required this.token,
    required this.name,
    required this.age,
    required this.gender,
    required this.relationshipStatus,
    required this.interests,
  });

  @override
  State<PersonalityTestScreen> createState() => _PersonalityTestScreenState();
}

class _PersonalityTestScreenState extends State<PersonalityTestScreen> {
  int _currentIndex = 0;
  String? _selectedOption;
  final List<String> _answers = [];
  bool _isSubmitting = false;

  final List<PersonalityQuestion> _questions = [
    PersonalityQuestion(
      category: 'Social',
      question: 'In a social gathering or a free weekend, where are you found?',
      options: ['Introvert', 'Extrovert'],
    ),
    PersonalityQuestion(
      category: 'Communication',
      question: 'How do you prefer to resolve conflicts?',
      options: ['Deep Talks', 'Space First'],
    ),
    PersonalityQuestion(
      category: 'Social Frequency',
      question: 'How often do you go out or socialize?',
      options: ['Rarely Social', 'Very Social'],
    ),
    PersonalityQuestion(
      category: 'Love Language',
      question: 'What matters most to you?',
      options: ['Words of Affirmation', 'Acts of Service'],
    ),
    PersonalityQuestion(
      category: 'Confidence',
      question: 'How would you describe your confidence level?',
      options: ['High Confidence', 'Medium Confidence'],
    ),
    PersonalityQuestion(
      category: 'Values',
      question: 'The foundation of a relationship is...',
      options: ['Trust', 'Fun'],
    ),
  ];

  void _nextQuestion() {
    if (_selectedOption == null) return;
    
    _answers.add(_selectedOption!);

    if (_currentIndex < _questions.length - 1) {
      setState(() {
        _currentIndex++;
        _selectedOption = null;
      });
    } else {
      _submitOnboarding();
    }
  }

  Future<void> _submitOnboarding() async {
    setState(() => _isSubmitting = true);

    try {
      final payload = {
        'name': widget.name,
        'age': widget.age,
        'gender': widget.gender,
        'relationshipStatus': widget.relationshipStatus,
        'interests': widget.interests,
        'answers': _answers,
      };

      print('--- ONBOARDING PAYLOAD ---');
      print(jsonEncode(payload));

      final response = await http.post(
        Uri.parse(ApiConstants.completeOnboarding),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${widget.token}',
        },
        body: jsonEncode(payload),
      );

      print('--- API STATUS CODE: ${response.statusCode} ---');
      print('--- API RESPONSE BODY ---');
      print(response.body);

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        if (mounted) {
          _showCompletionDialog(data['personalityType'], data['personalityScore']);
        }
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(data['message'] ?? 'Submission failed')),
          );
        }
      }
    } catch (e) {
      print('--- API ERROR: $e ---');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Connection error')),
        );
      }
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  void _showCompletionDialog(String type, Map<String, dynamic> score) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: AlertDialog(
          backgroundColor: Colors.white.withOpacity(0.1),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.favorite, color: Colors.pinkAccent, size: 80),
              const SizedBox(height: 20),
              Text(
                'Type: $type',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Text(
                'Scores: ${score.entries.map((e) => "${e.key}: ${e.value}").join(", ")}',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white70, fontSize: 14),
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => const DashboardScreen()),
                    (route) => false,
                  );
                },
                style: ElevatedButton.styleFrom(backgroundColor: Colors.pinkAccent),
                child: const Text('GO TO DASHBOARD', style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    double progress = (_currentIndex + 1) / _questions.length;
    final currentQuestion = _questions[_currentIndex];

    return Scaffold(
      backgroundColor: const Color(0xFF0F0F1A),
      body: Stack(
        children: [
          const DynamicParticleEngine(),
          SafeArea(
            child: _isSubmitting 
              ? const Center(child: CircularProgressIndicator(color: Colors.pinkAccent))
              : Column(
              children: [
                LinearProgressIndicator(value: progress, backgroundColor: Colors.white10, color: Colors.pinkAccent),
                const SizedBox(height: 40),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: Text(
                    currentQuestion.question,
                    style: const TextStyle(fontSize: 24, color: Colors.white, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 40),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 28),
                    children: currentQuestion.options.map((option) => _buildOption(option)).toList(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOption(String option) {
    bool isSelected = _selectedOption == option;
    return GestureDetector(
      onTap: () {
        setState(() => _selectedOption = option);
        Future.delayed(const Duration(milliseconds: 300), _nextQuestion);
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isSelected ? Colors.pinkAccent : Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.white12),
        ),
        child: Text(
          option,
          style: TextStyle(color: isSelected ? Colors.white : Colors.white70, fontSize: 18),
        ),
      ),
    );
  }
}
