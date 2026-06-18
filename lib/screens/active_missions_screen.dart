import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';

class ActiveMissionsScreen extends StatefulWidget {
  const ActiveMissionsScreen({super.key});

  @override
  State<ActiveMissionsScreen> createState() => _ActiveMissionsScreenState();
}

class _ActiveMissionsScreenState extends State<ActiveMissionsScreen> with TickerProviderStateMixin {
  late AnimationController _pulseController;
  int _streak = 7;
  Timer? _countdownTimer;
  Duration _timeLeft = const Duration(hours: 4, minutes: 22);

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _startTimer();
  }

  void _startTimer() {
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_timeLeft.inSeconds > 0) {
          _timeLeft -= const Duration(seconds: 1);
        }
      });
    });
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _countdownTimer?.cancel();
    super.dispose();
  }

  String _formatDuration(Duration d) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    return "${twoDigits(d.inHours)}h:${twoDigits(d.inMinutes.remainder(60))}m:${twoDigits(d.inSeconds.remainder(60))}s";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F1A),
      body: Stack(
        children: [
          // Background Glow
          Positioned(
            top: -100,
            left: -100,
            child: Container(
              width: 400,
              height: 400,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.blueAccent.withOpacity(0.1),
              ),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 60, sigmaY: 60),
                child: Container(color: Colors.transparent),
              ),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                _buildAppBar(),
                _buildStreakHeader(),
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildSectionTitle('Active Missions'),
                        const SizedBox(height: 15),
                        _buildMissionCard(
                          type: 'DAILY SPARK',
                          title: 'The Callback Cue',
                          description: 'Mention an inside joke from your last conversation in today\'s chat.',
                          xp: 20,
                          color: Colors.cyanAccent,
                          difficulty: 'Easy',
                          isNew: true,
                        ),
                        const SizedBox(height: 20),
                        _buildMissionCard(
                          type: 'WEEKLY QUEST',
                          title: 'Voice over Text',
                          description: 'Initiate a voice call and keep it under 10 minutes. Leave them wanting more.',
                          xp: 100,
                          color: Colors.purpleAccent,
                          difficulty: 'Medium',
                        ),
                        const SizedBox(height: 20),
                        _buildLockedMission(
                          type: 'BOSS BATTLE',
                          title: 'The Low-Pressure Date',
                          xp: 300,
                          timer: 'Locks for 18h',
                        ),
                        const SizedBox(height: 30),
                        _buildMissionStats(),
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

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
          const Text(
            'MISSION CONTROL',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              letterSpacing: 2,
              fontSize: 18,
            ),
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.05),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.info_outline, color: Colors.white70, size: 20),
          ),
          const SizedBox(width: 10),
        ],
      ),
    );
  }

  Widget _buildStreakHeader() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.orangeAccent.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const Text('🔥', style: TextStyle(fontSize: 24)),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$_streak DAY STREAK',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: 16,
                    ),
                  ),
                  const Text(
                    'Rizz Streak Active',
                    style: TextStyle(color: Colors.orangeAccent, fontSize: 10, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Text('RESETS IN', style: TextStyle(color: Colors.white38, fontSize: 10)),
              Text(
                _formatDuration(_timeLeft),
                style: const TextStyle(
                  color: Colors.white,
                  fontFamily: 'monospace',
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title.toUpperCase(),
      style: const TextStyle(
        color: Colors.white,
        fontSize: 14,
        fontWeight: FontWeight.w900,
        letterSpacing: 1.5,
      ),
    );
  }

  Widget _buildMissionCard({
    required String type,
    required String title,
    required String description,
    required int xp,
    required Color color,
    required String difficulty,
    bool isNew = false,
  }) {
    return AnimatedBuilder(
      animation: _pulseController,
      builder: (context, child) {
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25),
            boxShadow: [
              BoxShadow(
                color: isNew ? color.withOpacity(0.2 * _pulseController.value) : Colors.transparent,
                blurRadius: 15,
                spreadRadius: 2,
              ),
            ],
          ),
          child: child,
        );
      },
      child: GestureDetector(
        onTap: () => _showMissionDetails(title, description, xp, color),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(25),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.05),
                borderRadius: BorderRadius.circular(25),
                border: Border.all(color: color.withOpacity(0.3)),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [color.withOpacity(0.1), Colors.transparent],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: color.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          type,
                          style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.bold),
                        ),
                      ),
                      Text(
                        '+$xp XP',
                        style: TextStyle(color: color, fontWeight: FontWeight.w900, fontSize: 16),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Text(
                    title,
                    style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    description,
                    style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 13, height: 1.4),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Icon(Icons.bar_chart_rounded, color: color, size: 16),
                      const SizedBox(width: 5),
                      Text(difficulty, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.bold)),
                      const Spacer(),
                      const Text(
                        'TAP TO START',
                        style: TextStyle(color: Colors.white38, fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 1),
                      ),
                      const Icon(Icons.arrow_forward_ios_rounded, color: Colors.white38, size: 12),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLockedMission({
    required String type,
    required String title,
    required int xp,
    required String timer,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.02),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                type,
                style: const TextStyle(color: Colors.white24, fontSize: 10, fontWeight: FontWeight.bold),
              ),
              const Icon(Icons.lock_outline_rounded, color: Colors.white24, size: 18),
            ],
          ),
          const SizedBox(height: 15),
          Text(
            title,
            style: const TextStyle(color: Colors.white24, fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  timer,
                  style: const TextStyle(color: Colors.white38, fontSize: 10, fontWeight: FontWeight.bold),
                ),
              ),
              const Spacer(),
              Text('+$xp XP', style: const TextStyle(color: Colors.white10, fontWeight: FontWeight.w900)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMissionStats() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.03),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Column(
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Missions Completed', style: TextStyle(color: Colors.white60, fontSize: 13)),
              Text('24', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(5),
            child: LinearProgressIndicator(
              value: 0.6,
              backgroundColor: Colors.white.withOpacity(0.05),
              valueColor: const AlwaysStoppedAnimation(Colors.blueAccent),
            ),
          ),
        ],
      ),
    );
  }

  void _showMissionDetails(String title, String description, int xp, Color color) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => _MissionDetailsSheet(
        title: title,
        description: description,
        xp: xp,
        color: color,
        onComplete: (proof) {
          Navigator.pop(context);
          _showXPPopUp(xp);
        },
      ),
    );
  }

  void _showXPPopUp(int xp) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => _XPNotification(xp: xp),
    );
  }
}

class _MissionDetailsSheet extends StatefulWidget {
  final String title;
  final String description;
  final int xp;
  final Color color;
  final Function(String) onComplete;

  const _MissionDetailsSheet({
    required this.title,
    required this.description,
    required this.xp,
    required this.color,
    required this.onComplete,
  });

  @override
  State<_MissionDetailsSheet> createState() => _MissionDetailsSheetState();
}

class _MissionDetailsSheetState extends State<_MissionDetailsSheet> {
  bool _isUploading = false;
  String? _outcome;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF151525),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
        border: Border.all(color: widget.color.withOpacity(0.2)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.white12,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 25),
          Text(
            widget.title,
            style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Text(
            widget.description,
            style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 16, height: 1.5),
          ),
          const SizedBox(height: 30),
          const Text(
            'COACH TOOLKIT',
            style: TextStyle(color: Colors.white38, fontSize: 12, fontWeight: FontWeight.w900, letterSpacing: 1),
          ),
          const SizedBox(height: 12),
          _buildTemplateCard('Casual: "Hey, remember that...?"'),
          _buildTemplateCard('Witty: "Tell me I\'m wrong, but..."'),
          const SizedBox(height: 30),
          const Text(
            'UPLOAD PROOF',
            style: TextStyle(color: Colors.white38, fontSize: 12, fontWeight: FontWeight.w900, letterSpacing: 1),
          ),
          const SizedBox(height: 12),
          _buildUploadSection(),
          const SizedBox(height: 30),
          if (_outcome != null) ...[
            const Text(
              'THE OUTCOME',
              style: TextStyle(color: Colors.white38, fontSize: 12, fontWeight: FontWeight.w900, letterSpacing: 1),
            ),
            const SizedBox(height: 12),
            _buildOutcomeSelector(),
            const SizedBox(height: 30),
          ],
          SizedBox(
            width: double.infinity,
            height: 55,
            child: ElevatedButton(
              onPressed: _outcome != null ? () => widget.onComplete('success') : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: widget.color,
                foregroundColor: Colors.black,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                disabledBackgroundColor: Colors.white10,
              ),
              child: const Text('CLAIM REWARD', style: TextStyle(fontWeight: FontWeight.w900)),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildTemplateCard(String text) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Row(
        children: [
          Expanded(child: Text(text, style: const TextStyle(color: Colors.white70, fontSize: 14))),
          const Icon(Icons.copy_rounded, color: Colors.white24, size: 18),
        ],
      ),
    );
  }

  Widget _buildUploadSection() {
    return GestureDetector(
      onTap: () {
        setState(() => _isUploading = true);
        Future.delayed(const Duration(seconds: 2), () {
          if (mounted) {
            setState(() {
              _isUploading = false;
              _outcome = 'pending';
            });
          }
        });
      },
      child: Container(
        height: 100,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.03),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.white10, style: BorderStyle.solid),
        ),
        child: Center(
          child: _isUploading
              ? const CircularProgressIndicator()
              : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.add_photo_alternate_rounded, color: widget.color.withOpacity(0.5)),
                    const SizedBox(height: 8),
                    const Text('Upload Screenshot', style: TextStyle(color: Colors.white38, fontSize: 12)),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildOutcomeSelector() {
    return Row(
      children: [
        Expanded(child: _buildOutcomeBtn('🤩 Loved it', Colors.greenAccent)),
        const SizedBox(width: 10),
        Expanded(child: _buildOutcomeBtn('😐 Dry', Colors.orangeAccent)),
        const SizedBox(width: 10),
        Expanded(child: _buildOutcomeBtn('👻 Ghosted', Colors.redAccent)),
      ],
    );
  }

  Widget _buildOutcomeBtn(String label, Color color) {
    bool isSelected = _outcome == label;
    return GestureDetector(
      onTap: () => setState(() => _outcome = label),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.2) : Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isSelected ? color : Colors.transparent),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: isSelected ? color : Colors.white38,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}

class _XPNotification extends StatelessWidget {
  final int xp;
  const _XPNotification({required this.xp});

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
      child: Dialog(
        backgroundColor: Colors.transparent,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('🎉', style: TextStyle(fontSize: 80)),
            const SizedBox(height: 20),
            const Text(
              'MISSION ACCOMPLISHED',
              style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w900, letterSpacing: 2),
            ),
            const SizedBox(height: 10),
            Text(
              '+$xp XP',
              style: const TextStyle(color: Colors.cyanAccent, fontSize: 40, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              'Rizz Level Increasing...',
              style: TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: 150,
              height: 50,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                ),
                child: const Text('HELL YEAH!', style: TextStyle(fontWeight: FontWeight.w900)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
