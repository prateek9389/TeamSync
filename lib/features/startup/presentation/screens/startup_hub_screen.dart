import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/premium_card.dart';
import '../../../../core/widgets/glass_container.dart';
import '../../../../core/widgets/premium_button.dart';
import '../../../../core/widgets/custom_text_field.dart';

class StartupHubScreen extends StatefulWidget {
  const StartupHubScreen({Key? key}) : super(key: key);

  @override
  State<StartupHubScreen> createState() => _StartupHubScreenState();
}

class _StartupHubScreenState extends State<StartupHubScreen> {
  final List<Map<String, dynamic>> _startups = [
    {
      'title': 'EcoSphere AI',
      'tagline': 'Decentralized carbon tracking nodes using machine learning.',
      'stage': 'Pre-Seed',
      'industry': 'GreenTech & AI',
      'equityOffering': '12% - 25%',
      'rolesNeeded': ['AI Engineer', 'Lead Architect'],
      'mentor': 'David Miller (Ex-Tesla)',
    },
    {
      'title': 'DeFi PayFlow',
      'tagline': 'B2B payment processing gates connecting Solana to Stripe.',
      'stage': 'Seed Round',
      'industry': 'Fintech & Web3',
      'equityOffering': '5% - 15%',
      'rolesNeeded': ['Rust Developer', 'Marketing Lead'],
      'mentor': 'Sarah Vance (Coinbase VC)',
    }
  ];

  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _taglineController = TextEditingController();
  final _equityController = TextEditingController();
  final _rolesController = TextEditingController();

  bool _isPublishing = false;

  @override
  void dispose() {
    _titleController.dispose();
    _taglineController.dispose();
    _equityController.dispose();
    _rolesController.dispose();
    super.dispose();
  }

  void _showPublishPitchSheet(BuildContext context, bool isDark) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          decoration: BoxDecoration(
            color: isDark ? AppColors.bgDark : AppColors.bgLight,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(28),
              topRight: Radius.circular(28),
            ),
          ),
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom + 24,
            top: 24,
            left: 20,
            right: 20,
          ),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Publish Startup Pitch',
                    style: AppTypography.h3(isDark: isDark).copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),
                  CustomTextField(
                    controller: _titleController,
                    labelText: 'Startup Name',
                    hintText: 'e.g. HealthSync AI',
                    prefixIcon: Icons.business,
                    validator: (val) => val!.isEmpty ? 'Please enter startup name' : null,
                  ),
                  const SizedBox(height: 16),
                  CustomTextField(
                    controller: _taglineController,
                    labelText: 'Tagline & Concept',
                    hintText: 'Decentralized hospital queue analytics...',
                    maxLines: 2,
                    validator: (val) => val!.isEmpty ? 'Please write concept description' : null,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: CustomTextField(
                          controller: _equityController,
                          labelText: 'Equity Offering',
                          hintText: 'e.g. 10% - 15%',
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: CustomTextField(
                          controller: _rolesController,
                          labelText: 'Co-Founding Roles',
                          hintText: 'CTO, COO',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 28),
                  PremiumButton(
                    text: 'Publish pitch',
                    isLoading: _isPublishing,
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        setState(() => _isPublishing = true);
                        Future.delayed(const Duration(seconds: 1), () {
                          if (mounted) {
                            setState(() {
                              _isPublishing = false;
                              _startups.insert(0, {
                                'title': _titleController.text,
                                'tagline': _taglineController.text,
                                'stage': 'Idea Phase',
                                'industry': 'Tech SaaS',
                                'equityOffering': _equityController.text.isEmpty ? 'Negotiable' : _equityController.text,
                                'rolesNeeded': _rolesController.text.split(','),
                                'mentor': 'TBD',
                              });
                            });
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Startup pitch successfully published!'), backgroundColor: AppColors.success),
                            );
                            _titleController.clear();
                            _taglineController.clear();
                            _equityController.clear();
                            _rolesController.clear();
                          }
                        });
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Startup Hub'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Top Promo Header
            _buildPromoBanner(isDark),
            const SizedBox(height: 24),

            // Startup Pitches list
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Active Co-Founder Recruits',
                  style: AppTypography.h3(isDark: isDark).copyWith(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: () => _showPublishPitchSheet(context, isDark),
                  child: const Text('+ Post Pitch'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ..._startups.map((s) => _buildStartupCard(s, isDark)),
            
            const SizedBox(height: 24),

            // Mentors list
            Text(
              'Featured Startup Mentors',
              style: AppTypography.h3(isDark: isDark).copyWith(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _buildMentorsSection(isDark),
          ],
        ),
      ),
    );
  }

  Widget _buildPromoBanner(bool isDark) {
    return PremiumCard(
      gradient: AppColors.primaryGradient,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.rocket_launch, color: Colors.white, size: 36),
          const SizedBox(height: 12),
          const Text(
            'Sync. Co-Found. Accelerate.',
            style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Text(
            'Search co-founders by skills compatibility score, connect with startup accelerators, or book pitches directly with verified VC mentors.',
            style: TextStyle(color: Colors.white.withOpacity(0.85), fontSize: 12, height: 1.5),
          ),
        ],
      ),
    );
  }

  Widget _buildStartupCard(Map<String, dynamic> s, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: PremiumCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  s['title'] as String,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.accent.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    s['stage'] as String,
                    style: const TextStyle(color: AppColors.accent, fontSize: 10, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 2),
            Text(
              s['industry'] as String,
              style: const TextStyle(color: AppColors.primary, fontSize: 11, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Text(
              s['tagline'] as String,
              style: TextStyle(fontSize: 12.5, color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight, height: 1.4),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Equity Range', style: TextStyle(fontSize: 10, color: Colors.grey)),
                    Text(s['equityOffering'] as String, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                  ],
                ),
                Row(
                  children: (s['rolesNeeded'] as List<String>).map((role) {
                    return Container(
                      margin: const EdgeInsets.only(left: 6),
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: isDark ? const Color(0xFF334155) : const Color(0xFFF1F5F9),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(role, style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold)),
                    );
                  }).toList(),
                )
              ],
            ),
            const SizedBox(height: 12),
            Divider(color: isDark ? AppColors.borderDark : AppColors.borderLight),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Assigned Mentor: ${s['mentor']}',
                  style: const TextStyle(fontSize: 11, fontStyle: FontStyle.italic),
                ),
                ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Connecting to ${s['title']} co-founding request...'), backgroundColor: AppColors.primary),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    visualDensity: VisualDensity.compact,
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  child: const Text('Connect', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildMentorsSection(bool isDark) {
    final mentors = [
      {'name': 'Marcus Aurelius', 'role': 'Founding VC Partner', 'firm': 'Neuron Ventures', 'avatar': 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=100'},
      {'name': 'Emily Watson', 'role': 'Product Accelerator Lead', 'firm': 'ForgeLab accelerator', 'avatar': 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=100'}
    ];

    return Column(
      children: mentors.map((m) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: PremiumCard(
            child: Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundImage: NetworkImage(m['avatar']!),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(m['name']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                      Text('${m['role']} at ${m['firm']}', style: TextStyle(fontSize: 11, color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight)),
                    ],
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Booking a pitch calendar session with ${m['name']}...'), backgroundColor: AppColors.success),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isDark ? AppColors.cardDark : Colors.white,
                    foregroundColor: isDark ? Colors.white : Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                      side: BorderSide(color: isDark ? AppColors.borderDark : AppColors.borderLight),
                    ),
                    visualDensity: VisualDensity.compact,
                  ),
                  child: const Text('Pitch A Session', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}
