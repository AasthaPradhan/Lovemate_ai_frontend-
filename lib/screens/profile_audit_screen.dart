import 'dart:ui';
import 'package:flutter/material.dart';

class ProfileAuditScreen extends StatefulWidget {
  const ProfileAuditScreen({super.key});

  @override
  State<ProfileAuditScreen> createState() => _ProfileAuditScreenState();
}

class _ProfileAuditScreenState extends State<ProfileAuditScreen> {
  final TextEditingController _bioController = TextEditingController();
  double _attractionScore = 0.65;
  bool _isScanning = false;

  void _runAudit() {
    setState(() => _isScanning = true);
    Future.delayed(const Duration(seconds: 3), () {
      setState(() {
        _isScanning = false;
        _attractionScore = 0.82;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F1A),
      body: Stack(
        children: [
          Positioned(
            top: -50,
            right: -50,
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.yellowAccent.withOpacity(0.1),
              ),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 40, sigmaY: 40),
                child: Container(color: Colors.transparent),
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                _buildAppBar(),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildScoreHeader(),
                        const SizedBox(height: 30),
                        _buildSectionTitle('Bio Rewriter'),
                        _buildBioInput(),
                        const SizedBox(height: 20),
                        _buildAuditButton(),
                        const SizedBox(height: 30),
                        _buildSectionTitle('Photo Analyzer Matrix'),
                        _buildPhotoGrid(),
                        const SizedBox(height: 30),
                        _buildSectionTitle('The Blueprint'),
                        _buildFixList(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (_isScanning) _buildScanningOverlay(),
        ],
      ),
    );
  }

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
          const Text(
            'PROFILE AUDIT',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.5,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScoreHeader() {
    return Container(
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.yellowAccent.withOpacity(0.15), Colors.transparent],
        ),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.yellowAccent.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Attraction Score',
                    style: TextStyle(color: Colors.white60, fontSize: 14),
                  ),
                  Text(
                    'Solid Vibe! 💎',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Text(
                '${(_attractionScore * 10).toStringAsFixed(1)}/10',
                style: const TextStyle(
                  color: Colors.yellowAccent,
                  fontSize: 32,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: _attractionScore,
              minHeight: 10,
              backgroundColor: Colors.white.withOpacity(0.05),
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.yellowAccent),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.w900,
          letterSpacing: 1,
        ),
      ),
    );
  }

  Widget _buildBioInput() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: TextField(
        controller: _bioController,
        maxLines: 3,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          hintText: 'Paste your current bio here...',
          hintStyle: TextStyle(color: Colors.white.withOpacity(0.2)),
          contentPadding: const EdgeInsets.all(20),
          border: InputBorder.none,
        ),
      ),
    );
  }

  Widget _buildAuditButton() {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        onPressed: _runAudit,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.yellowAccent,
          foregroundColor: Colors.black,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        child: const Text(
          'SCAN MY PROFILE',
          style: TextStyle(fontWeight: FontWeight.w900),
        ),
      ),
    );
  }

  Widget _buildPhotoGrid() {
    return Row(
      children: [
        Expanded(child: _buildPhotoSlot(Icons.add_a_photo_rounded, 'Main')),
        const SizedBox(width: 15),
        Expanded(child: _buildPhotoSlot(Icons.photo_library_rounded, 'Gallery')),
        const SizedBox(width: 15),
        Expanded(child: _buildPhotoSlot(Icons.auto_awesome_rounded, 'Vibe')),
      ],
    );
  }

  Widget _buildPhotoSlot(IconData icon, String label) {
    return Container(
      height: 120,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.03),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.1), style: BorderStyle.solid),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.white24, size: 30),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(color: Colors.white24, fontSize: 10)),
        ],
      ),
    );
  }

  Widget _buildFixList() {
    return Column(
      children: [
        _buildFixItem(false, 'Your 3rd photo has a cluttered background. Replace it with an outdoor shot.'),
        _buildFixItem(true, 'Your 1st photo has great eye contact. Keep it!'),
        _buildFixItem(false, 'Bio is a bit generic. Try the AI rewriter for more rizz.'),
      ],
    );
  }

  Widget _buildFixItem(bool isGood, String text) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Icon(
            isGood ? Icons.check_circle_rounded : Icons.error_rounded,
            color: isGood ? Colors.greenAccent : Colors.redAccent,
            size: 20,
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(color: Colors.white, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScanningOverlay() {
    return Container(
      color: Colors.black.withOpacity(0.8),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(color: Colors.yellowAccent),
            const SizedBox(height: 30),
            const Text(
              'ANALYZING VIBES...',
              style: TextStyle(
                color: Colors.yellowAccent,
                fontWeight: FontWeight.w900,
                letterSpacing: 2,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Scanning for Red Flags & Attraction points',
              style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
