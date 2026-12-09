import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/premium_button.dart';
import '../../../../core/widgets/glass_container.dart';
import 'login_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({Key? key}) : super(key: key);

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingSlideData> _slides = [
    OnboardingSlideData(
      title: 'Discover Ideal Teammates',
      description: 'Our advanced AI engine matches you with compatible partners by parsing skills, experiences, and project compatibility indexes.',
      gradient: AppColors.primaryGradient,
      illustrationType: IllustrationType.radar,
    ),
    OnboardingSlideData(
      title: 'Assemble Dream Teams',
      description: 'Create workspaces for Hackathons, Startups, Research papers, open-source projects or freelance clients in one click.',
      gradient: AppColors.accentGradient,
      illustrationType: IllustrationType.nodes,
    ),
    OnboardingSlideData(
      title: 'Collaborate & Ship Faster',
      description: 'Leverage our integrated real-time team chat, Kanban boards, documents trackers, and code sync logs.',
      gradient: const LinearGradient(
        colors: [AppColors.accent, AppColors.success],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      illustrationType: IllustrationType.board,
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.bgDark : AppColors.bgLight,
      body: Stack(
        children: [
          // Background soft glowing blob lights
          Positioned(
            top: -80, right: -80,
            child: Container(
              width: 250, height: 250,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _slides[_currentPage].gradient.colors.first.withValues(alpha: 0.15),
              ),
            ),
          ),
          
          SafeArea(
            child: Column(
              children: [
                // Top Header (Skip & Stats)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${_currentPage + 1} / ${_slides.length}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white60 : Colors.black54,
                          fontSize: 13,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(builder: (context) => const LoginScreen()),
                          );
                        },
                        child: Text(
                          'Skip',
                          style: TextStyle(
                            color: isDark ? AppColors.accent : AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Slide Builder PageView
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    onPageChanged: (index) {
                      setState(() {
                        _currentPage = index;
                      });
                    },
                    itemCount: _slides.length,
                    itemBuilder: (context, index) {
                      final slide = _slides[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Glowing Custom-Painted Interactive Illustration
                            Container(
                              height: 240,
                              width: double.infinity,
                              alignment: Alignment.center,
                              child: _buildIllustration(slide.illustrationType, slide.gradient, isDark),
                            ),
                            const SizedBox(height: 40),
                            // Text Title
                            Text(
                              slide.title,
                              style: AppTypography.h2(isDark: isDark).copyWith(
                                fontWeight: FontWeight.bold,
                                fontSize: 26,
                                letterSpacing: -0.5,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 16),
                            // Text Description
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 12),
                              child: Text(
                                slide.description,
                                style: AppTypography.bodyMedium(isDark: isDark).copyWith(
                                  color: isDark ? Colors.white60 : Colors.black87,
                                  height: 1.6,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),

                // Bottom Navigation controls
                Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    children: [
                      // Smooth dynamic dot indicator
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          _slides.length,
                          (index) => AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            height: 6,
                            width: _currentPage == index ? 24 : 6,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(3),
                              gradient: _currentPage == index ? _slides[index].gradient : null,
                              color: _currentPage == index ? null : (isDark ? Colors.white24 : Colors.black12),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 32),
                      
                      // Next/Get-Started CTA button
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: PremiumButton(
                          text: _currentPage == _slides.length - 1 ? 'Get Started' : 'Next',
                          gradient: _slides[_currentPage].gradient,
                          onPressed: () {
                            if (_currentPage < _slides.length - 1) {
                              _pageController.nextPage(
                                duration: const Duration(milliseconds: 500),
                                curve: Curves.easeInOutCubic,
                              );
                            } else {
                              Navigator.of(context).pushReplacement(
                                MaterialPageRoute(builder: (context) => const LoginScreen()),
                              );
                            }
                          },
                        ),
                      ),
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

  Widget _buildIllustration(IllustrationType type, Gradient gradient, bool isDark) {
    switch (type) {
      case IllustrationType.radar:
        return const PulsingRadarIllustration();
      case IllustrationType.nodes:
        return const ConnectedNodesIllustration();
      case IllustrationType.board:
        return const KanbanBoardIllustration();
    }
  }
}

// -------------------------------------------------------------
// Animated Custom Illustration Widgets
// -------------------------------------------------------------

class PulsingRadarIllustration extends StatefulWidget {
  const PulsingRadarIllustration({Key? key}) : super(key: key);

  @override
  State<PulsingRadarIllustration> createState() => _PulsingRadarIllustrationState();
}

class _PulsingRadarIllustrationState extends State<PulsingRadarIllustration> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return CustomPaint(
          size: const Size(220, 220),
          painter: RadarPainter(progress: _controller.value, isDark: isDark),
        );
      },
    );
  }
}

class RadarPainter extends CustomPainter {
  final double progress;
  final bool isDark;

  RadarPainter({required this.progress, required this.isDark});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final paint = Paint()
      ..color = (isDark ? AppColors.primary : AppColors.primary).withOpacity(0.08)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    // Concentric scanner circles
    canvas.drawCircle(center, 40, paint);
    canvas.drawCircle(center, 80, paint);
    canvas.drawCircle(center, 120, paint);

    // Pulse sweep gradient circle
    final sweepPaint = Paint()
      ..shader = SweepGradient(
        colors: [
          AppColors.primary.withOpacity(0.35),
          AppColors.primary.withOpacity(0.0),
        ],
        stops: const [0.0, 0.25],
        transform: GradientRotation(progress * 2 * math.pi),
      ).createShader(Rect.fromCircle(center: center, radius: 120))
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, 120, sweepPaint);

    // Floating mockup targets (Talent coordinates)
    final targetPaint = Paint()
      ..color = AppColors.accent
      ..style = PaintingStyle.fill;

    final positions = [
      Offset(center.dx - 50, center.dy - 40),
      Offset(center.dx + 60, center.dy + 30),
      Offset(center.dx - 30, center.dy + 70),
    ];

    for (var pos in positions) {
      canvas.drawCircle(pos, 5, targetPaint);
      canvas.drawCircle(pos, 12 * (1.0 - (progress * 2) % 1.0), Paint()
        ..color = AppColors.accent.withOpacity(0.3 * (1.0 - (progress * 2) % 1.0))
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1);
    }

    // AI matching score bubble
    final textPainter = TextPainter(
      text: const TextSpan(
        text: '98% Match',
        style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    
    final chipRect = Rect.fromLTWH(center.dx - 35, center.dy - 10, 70, 20);
    canvas.drawRRect(RRect.fromRectAndRadius(chipRect, const Radius.circular(10)), Paint()..color = AppColors.primary);
    textPainter.paint(canvas, Offset(center.dx - textPainter.width / 2, center.dy - textPainter.height / 2));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

// -------------------------------------------------------------
// 2. Connected Nodes Illustration
// -------------------------------------------------------------

class ConnectedNodesIllustration extends StatefulWidget {
  const ConnectedNodesIllustration({Key? key}) : super(key: key);

  @override
  State<ConnectedNodesIllustration> createState() => _ConnectedNodesIllustrationState();
}

class _ConnectedNodesIllustrationState extends State<ConnectedNodesIllustration> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        double offset = _controller.value * 12;
        return SizedBox(
          width: 260,
          height: 200,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Central Node
              Container(
                width: 70,
                height: 70,
                decoration: const BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.rocket_launch, color: Colors.white, size: 32),
              ),
              // Node 1 (Developer)
              AnimatedPositioned(
                duration: Duration.zero,
                top: 20 + offset,
                left: 30,
                child: _buildNodeCircle(Icons.code, AppColors.accent, isDark),
              ),
              // Node 2 (Designer)
              AnimatedPositioned(
                duration: Duration.zero,
                top: 20 + offset,
                right: 30,
                child: _buildNodeCircle(Icons.brush_outlined, AppColors.warning, isDark),
              ),
              // Node 3 (AI Expert)
              AnimatedPositioned(
                duration: Duration.zero,
                bottom: 20 - offset,
                child: _buildNodeCircle(Icons.psychology, AppColors.success, isDark),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildNodeCircle(IconData icon, Color color, bool isDark) {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        color: isDark ? AppColors.cardDark : Colors.white,
        shape: BoxShape.circle,
        border: Border.all(color: color, width: 2),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.2),
            blurRadius: 12,
          )
        ]
      ),
      child: Icon(icon, color: color, size: 24),
    );
  }
}

// -------------------------------------------------------------
// 3. Kanban Workspace Illustration
// -------------------------------------------------------------

class KanbanBoardIllustration extends StatefulWidget {
  const KanbanBoardIllustration({Key? key}) : super(key: key);

  @override
  State<KanbanBoardIllustration> createState() => _KanbanBoardIllustrationState();
}

class _KanbanBoardIllustrationState extends State<KanbanBoardIllustration> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        double shift = _controller.value * 200;
        return Container(
          width: 280,
          height: 180,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF1E293B).withOpacity(0.5) : Colors.white.withOpacity(0.5),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: isDark ? Colors.white10 : Colors.black12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Column Headers
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildColumnHeader('To Do', AppColors.primary),
                  _buildColumnHeader('In Progress', AppColors.accent),
                  _buildColumnHeader('Done', AppColors.success),
                ],
              ),
              const SizedBox(height: 12),
              // Mock Kanban Cards
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          _buildMiniCard('Auth Setup', isDark),
                          _buildMiniCard('Draft Pitch', isDark),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        children: [
                          _buildMiniCard('VC Demo', isDark, active: true),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        children: [
                          _buildMiniCard('UI Mockups', isDark, done: true),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildColumnHeader(String title, Color indicatorColor) {
    return Row(
      children: [
        CircleAvatar(radius: 3, backgroundColor: indicatorColor),
        const SizedBox(width: 4),
        Text(title, style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Colors.grey)),
      ],
    );
  }

  Widget _buildMiniCard(String title, bool isDark, {bool active = false, bool done = false}) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF0F172A) : Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: active ? AppColors.accent : (isDark ? Colors.white10 : Colors.black12),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(width: 24, height: 3, color: done ? AppColors.success : AppColors.primary),
              const CircleAvatar(radius: 5, backgroundImage: NetworkImage('https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=50')),
            ],
          )
        ],
      ),
    );
  }
}

enum IllustrationType { radar, nodes, board }

class OnboardingSlideData {
  final String title;
  final String description;
  final Gradient gradient;
  final IllustrationType illustrationType;

  OnboardingSlideData({
    required this.title,
    required this.description,
    required this.gradient,
    required this.illustrationType,
  });
}
