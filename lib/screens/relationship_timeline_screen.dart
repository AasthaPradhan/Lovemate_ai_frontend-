import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:lovemate_ai/screens/memory_upload_screen.dart';
import 'package:lovemate_ai/widgets/particle_engine.dart';

class RelationshipTimelineScreen extends StatefulWidget {
  const RelationshipTimelineScreen({super.key});

  @override
  State<RelationshipTimelineScreen> createState() => _RelationshipTimelineScreenState();
}

class _RelationshipTimelineScreenState extends State<RelationshipTimelineScreen> {
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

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
                  child: ListView.builder(
                    controller: _scrollController,
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                    itemCount: _memories.length,
                    itemBuilder: (context, index) {
                      return _buildPolaroidCard(_memories[index], index);
                    },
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
            'ROMANTIC MEMOIR',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              letterSpacing: 3,
              fontSize: 14,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.add_a_photo_outlined, color: Colors.pinkAccent),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const MemoryUploadScreen()),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildPolaroidCard(Map<String, dynamic> memory, int index) {
    return AnimatedBuilder(
      animation: _scrollController,
      builder: (context, child) {
        double offset = 0.0;
        if (_scrollController.hasClients) {
          offset = _scrollController.offset;
        }
        
        // Simple parallax/tilt logic based on scroll position
        double itemOffset = index * 450.0; // Estimated height
        double difference = itemOffset - offset;
        double tilt = (difference / 1000).clamp(-0.05, 0.05);

        return Transform(
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.001)
            ..rotateX(tilt)
            ..rotateY(tilt * 0.5),
          alignment: Alignment.center,
          child: Container(
            margin: const EdgeInsets.only(bottom: 50),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(4),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Stack(
                  children: [
                    AspectRatio(
                      aspectRatio: 1,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          image: DecorationImage(
                            image: NetworkImage(memory['image']),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    if (memory['badge'] != null)
                      Positioned(
                        top: 10,
                        right: 10,
                        child: _buildEventBadge(memory['badge']),
                      ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
                  width: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        memory['date'],
                        style: TextStyle(
                          fontFamily: 'Georgia',
                          color: Colors.grey[400],
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        memory['title'],
                        style: const TextStyle(
                          fontFamily: 'Georgia',
                          color: Colors.black87,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (memory['hasVoiceNote'] == true) ...[
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            const Icon(Icons.mic, color: Colors.pinkAccent, size: 16),
                            const SizedBox(width: 5),
                            Container(
                              height: 2,
                              width: 100,
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(colors: [Colors.pinkAccent, Colors.purpleAccent]),
                                borderRadius: BorderRadius.circular(1),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildEventBadge(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.pinkAccent.withOpacity(0.3), blurRadius: 10),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.auto_awesome, color: Colors.pinkAccent, size: 12),
          const SizedBox(width: 5),
          Text(
            label,
            style: const TextStyle(
              color: Colors.pinkAccent,
              fontWeight: FontWeight.bold,
              fontSize: 10,
              letterSpacing: 1,
            ),
          ),
        ],
      ),
    );
  }

  final List<Map<String, dynamic>> _memories = [
    {
      'title': 'The First Hello',
      'date': 'Oct 12, 2022',
      'image': 'https://images.unsplash.com/photo-1511733334857-e8908ee87821?auto=format&fit=crop&w=800&q=80',
      'badge': '✨ First Meet',
      'hasVoiceNote': true,
    },
    {
      'title': 'Coffee & Conversations',
      'date': 'Oct 20, 2022',
      'image': 'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?auto=format&fit=crop&w=800&q=80',
      'badge': '🍷 First Date',
      'hasVoiceNote': false,
    },
    {
      'title': 'The Big Question',
      'date': 'June 15, 2023',
      'image': 'https://images.unsplash.com/photo-1515934751635-c81c6bc9a2d8?auto=format&fit=crop&w=800&q=80',
      'badge': '💍 The Proposal',
      'hasVoiceNote': true,
    },
  ];
}
