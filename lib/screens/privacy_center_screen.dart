import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:lovemate_ai/widgets/particle_engine.dart';

class PrivacyCenterScreen extends StatefulWidget {
  const PrivacyCenterScreen({super.key});

  @override
  State<PrivacyCenterScreen> createState() => _PrivacyCenterScreenState();
}

class _PrivacyCenterScreenState extends State<PrivacyCenterScreen> {
  bool _lockApp = true;
  bool _hideVault = false;
  bool _incognitoChat = true;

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
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 20),
                        _buildSecurityStatus(),
                        const SizedBox(height: 40),
                        _buildSectionTitle("DATA MANAGEMENT"),
                        const SizedBox(height: 20),
                        _buildPrivacyTile(
                          "Manage Memories",
                          "Control who sees your timeline",
                          Icons.photo_library_outlined,
                          Colors.blueAccent,
                        ),
                        _buildPrivacyTile(
                          "Chat Encryption",
                          "Reset or clear secure keys",
                          Icons.enhanced_encryption_outlined,
                          Colors.purpleAccent,
                        ),
                        _buildPrivacyTile(
                          "Vault Access",
                          "Manage biometric secondary lock",
                          Icons.fingerprint_rounded,
                          Colors.greenAccent,
                        ),
                        const SizedBox(height: 40),
                        _buildSectionTitle("APP SECURITY"),
                        const SizedBox(height: 20),
                        _buildSwitchTile(
                          "Biometric Lock",
                          "Require FaceID/Fingerprint on start",
                          _lockApp,
                          (val) => setState(() => _lockApp = val),
                        ),
                        _buildSwitchTile(
                          "Ghost Mode",
                          "Hide the Private Vault icon",
                          _hideVault,
                          (val) => setState(() => _hideVault = val),
                        ),
                        _buildSwitchTile(
                          "Incognito Insights",
                          "AI doesn't store chat sentiment",
                          _incognitoChat,
                          (val) => setState(() => _incognitoChat = val),
                        ),
                        const SizedBox(height: 40),
                        _buildDeleteDataButton(),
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
          colors: [Color(0xFF1A0B2E), Color(0xFF0F0916)],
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
            'PRIVACY CENTER',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              letterSpacing: 3,
              fontSize: 14,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.verified_user_outlined, color: Colors.greenAccent),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildSecurityStatus() {
    return Container(
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.greenAccent.withOpacity(0.05),
        borderRadius: BorderRadius.circular(35),
        border: Border.all(color: Colors.greenAccent.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          const Icon(Icons.shield_outlined, color: Colors.greenAccent, size: 40),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Your privacy is prioritized", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                Text("All your memories and chats are end-to-end encrypted.", style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(color: Colors.white70, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 2),
    );
  }

  Widget _buildPrivacyTile(String title, String subtitle, IconData icon, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.02),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                Text(subtitle, style: TextStyle(color: Colors.white24, fontSize: 11)),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: Colors.white12),
        ],
      ),
    );
  }

  Widget _buildSwitchTile(String title, String subtitle, bool value, Function(bool) onChanged) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.02),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                Text(subtitle, style: TextStyle(color: Colors.white24, fontSize: 11)),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: Colors.greenAccent,
            activeTrackColor: Colors.greenAccent.withOpacity(0.3),
            inactiveThumbColor: Colors.white24,
            inactiveTrackColor: Colors.white10,
          ),
        ],
      ),
    );
  }

  Widget _buildDeleteDataButton() {
    return Center(
      child: TextButton(
        onPressed: () {},
        child: const Text(
          "Wipe All Local Data",
          style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold, fontSize: 13),
        ),
      ),
    );
  }
}
