import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:lovemate_ai/widgets/particle_engine.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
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
                  child: ListView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    children: [
                      const SizedBox(height: 10),
                      
                      _buildSectionHeader("ACCOUNT SETTINGS"),
                      _buildSettingTile(Icons.person_outline, "Edit Profile"),
                      _buildSettingTile(Icons.badge_outlined, "Change Name"),
                      _buildSettingTile(Icons.email_outlined, "Change Email"),
                      _buildSettingTile(Icons.phone_outlined, "Change Phone Number"),
                      _buildSettingTile(Icons.lock_outline, "Change Password"),
                      _buildSettingTile(Icons.delete_outline, "Delete Account", color: Colors.redAccent),
                      
                      _buildSectionHeader("RELATIONSHIP SETTINGS"),
                      _buildSettingTile(Icons.favorite_border, "Relationship Status", trailing: "Relationship"),
                      _buildSettingTile(Icons.person_add_outlined, "Add Partner"),
                      _buildSettingTile(Icons.person_remove_outlined, "Remove Partner"),
                      _buildSettingTile(Icons.sync, "Couple Sync"),
                      
                      _buildSectionHeader("NOTIFICATION SETTINGS"),
                      _buildSectionSubHeader("AI Notifications"),
                      _buildSwitchTile(Icons.lightbulb_outline, "Daily Love Tip"),
                      _buildSwitchTile(Icons.psychology_outlined, "Relationship Advice"),
                      _buildSwitchTile(Icons.bolt_outlined, "Challenge Reminder"),
                      
                      _buildSectionSubHeader("Event Notifications"),
                      _buildSwitchTile(Icons.favorite_outline, "Anniversary Reminder"),
                      _buildSwitchTile(Icons.cake_outlined, "Birthday Reminder"),
                      _buildSwitchTile(Icons.wine_bar_outlined, "Date Reminder"),
                      
                      _buildSectionSubHeader("Chat Notifications"),
                      _buildSwitchTile(Icons.notifications_active_outlined, "AI Reply Alerts"),
                      _buildSwitchTile(Icons.phone_in_talk_outlined, "Voice Call Reminders"),
                      
                      _buildSectionHeader("PRIVACY & SECURITY"),
                      _buildSettingTile(Icons.security, "Security & 2FA"),
                      _buildSettingTile(Icons.devices_outlined, "Device Management"),
                      _buildSettingTile(Icons.visibility_off_outlined, "Hide Profile"),
                      _buildSettingTile(Icons.lock_outline, "Hide Relationship Status"),
                      _buildSettingTile(Icons.photo_library_outlined, "Hide Memories"),
                      
                      _buildSectionHeader("MEMORY VAULT SETTINGS"),
                      _buildSwitchTile(Icons.pin_outlined, "Lock with PIN"),
                      _buildSwitchTile(Icons.fingerprint, "Fingerprint Lock"),
                      _buildSwitchTile(Icons.face_retouching_natural, "Face Unlock"),
                      
                      _buildSectionHeader("AI PREFERENCES"),
                      _buildSettingTile(Icons.auto_awesome_outlined, "AI Personality", trailing: "Romantic"),
                      _buildSettingTile(Icons.language, "AI Language", trailing: "Hinglish"),
                      _buildSettingTile(Icons.record_voice_over_outlined, "AI Voice", trailing: "Female"),
                      
                      _buildSectionHeader("LOVEMATE AI DNA (PREMIUM)"),
                      _buildSwitchTile(Icons.memory, "Remember My Preferences"),
                      _buildSwitchTile(Icons.favorite, "Remember Partner Details"),
                      _buildSwitchTile(Icons.style_outlined, "Remember Dating Style"),
                      
                      _buildSectionHeader("APPEARANCE"),
                      _buildSettingTile(Icons.palette_outlined, "Theme", trailing: "Dark Mode"),
                      _buildSettingTile(Icons.app_shortcut_outlined, "App Icon"),
                      
                      _buildSectionHeader("COUPLE SETTINGS (SHARED)"),
                      _buildSettingTile(Icons.share_outlined, "Shared Access", subtitle: "Timeline, Memories, Goals, Calendar"),
                      _buildSettingTile(Icons.verified_user_outlined, "Couple Space Permissions", subtitle: "Who can edit Goals, Events, Memories"),
                      
                      _buildSectionHeader("SUBSCRIPTION"),
                      _buildSettingTile(Icons.star_outline, "Current Plan", trailing: "Premium"),
                      _buildSettingTile(Icons.upgrade, "Upgrade Plan"),
                      _buildSettingTile(Icons.cancel_outlined, "Cancel Plan"),
                      _buildSettingTile(Icons.history, "Payment History"),
                      
                      _buildSectionHeader("DATA & BACKUP"),
                      _buildSettingTile(Icons.download_outlined, "Export Data"),
                      _buildSettingTile(Icons.cloud_upload_outlined, "Cloud Backup"),
                      
                      _buildSectionHeader("REWARDS & REFERRALS"),
                      _buildSettingTile(Icons.card_giftcard, "Referral Code"),
                      _buildSettingTile(Icons.monetization_on_outlined, "Earn Credits"),
                      _buildSettingTile(Icons.person_add_alt_1_outlined, "Invite Friends"),
                      
                      _buildSectionHeader("SUPPORT CENTER"),
                      _buildSettingTile(Icons.help_outline, "FAQ"),
                      _buildSettingTile(Icons.contact_support_outlined, "Contact Support"),
                      _buildSettingTile(Icons.bug_report_outlined, "Report Bug"),
                      _buildSettingTile(Icons.tips_and_updates_outlined, "Suggest Feature"),
                      
                      _buildSectionHeader("ABOUT"),
                      _buildSettingTile(Icons.info_outline, "App Version", trailing: "v1.0.4"),
                      _buildSettingTile(Icons.description_outlined, "Terms & Conditions"),
                      _buildSettingTile(Icons.policy_outlined, "Privacy Policy"),
                      _buildSettingTile(Icons.gavel_outlined, "Community Guidelines"),
                      
                      const SizedBox(height: 100),
                    ],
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
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 20),
            onPressed: () => Navigator.pop(context),
          ),
          const Expanded(
            child: Text(
              "ADVANCED SETTINGS",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w900,
                letterSpacing: 3,
                fontSize: 14,
              ),
            ),
          ),
          const SizedBox(width: 48),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 30, bottom: 12, left: 10),
      child: Text(
        title,
        style: TextStyle(
          color: Colors.pinkAccent.withOpacity(0.9),
          fontSize: 11,
          fontWeight: FontWeight.w900,
          letterSpacing: 2.5,
        ),
      ),
    );
  }

  Widget _buildSectionSubHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 15, bottom: 8, left: 12),
      child: Text(
        title,
        style: TextStyle(
          color: Colors.white.withOpacity(0.4),
          fontSize: 10,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildSettingTile(IconData icon, String title, {String? subtitle, String? trailing, Color color = Colors.white}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.04),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 2),
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 20),
        ),
        title: Text(
          title,
          style: TextStyle(color: color, fontSize: 14, fontWeight: FontWeight.w500),
        ),
        subtitle: subtitle != null ? Text(
          subtitle,
          style: TextStyle(color: Colors.white.withOpacity(0.3), fontSize: 11),
        ) : null,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (trailing != null)
              Text(
                trailing,
                style: TextStyle(color: Colors.pinkAccent.withOpacity(0.6), fontSize: 12, fontWeight: FontWeight.bold),
              ),
            const SizedBox(width: 8),
            Icon(Icons.arrow_forward_ios, color: Colors.white.withOpacity(0.15), size: 14),
          ],
        ),
        onTap: () {},
      ),
    );
  }

  Widget _buildSwitchTile(IconData icon, String title) {
    bool isEnabled = true; // Mock state
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.04),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 2),
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.pinkAccent.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: Colors.pinkAccent, size: 20),
        ),
        title: Text(
          title,
          style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500),
        ),
        trailing: Switch(
          value: isEnabled,
          activeColor: Colors.pinkAccent,
          activeTrackColor: Colors.pinkAccent.withOpacity(0.3),
          inactiveThumbColor: Colors.white24,
          inactiveTrackColor: Colors.white10,
          onChanged: (val) {},
        ),
      ),
    );
  }
}
