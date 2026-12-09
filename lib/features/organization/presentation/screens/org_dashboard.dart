import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/premium_card.dart';
import '../../../../core/widgets/premium_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../core/widgets/glass_container.dart';
import '../../../../core/utils/app_responsive.dart';

class OrgDashboard extends StatefulWidget {
  const OrgDashboard({Key? key}) : super(key: key);

  @override
  State<OrgDashboard> createState() => _OrgDashboardState();
}

class _OrgDashboardState extends State<OrgDashboard> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _prizeController = TextEditingController();
  final _tagsController = TextEditingController();
  
  bool _isCreatingEvent = false;

  @override
  void dispose() {
    _titleController.dispose();
    _prizeController.dispose();
    _tagsController.dispose();
    super.dispose();
  }

  void _createNewHackathon() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isCreatingEvent = true;
      });

      Future.delayed(const Duration(seconds: 1), () {
        if (mounted) {
          setState(() {
            _isCreatingEvent = false;
          });
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Hackathon event published successfully!'), backgroundColor: AppColors.success),
          );
          _titleController.clear();
          _prizeController.clear();
          _tagsController.clear();
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Organization Panel'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Analytics row
            Row(
              children: [
                Expanded(
                  child: _buildMetricCard('Active Events', '3', Icons.event_available, Colors.purple, isDark),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildMetricCard('Approved Teams', '42', Icons.task_alt, Colors.green, isDark),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildMetricCard('Registrations', '398', Icons.people_outline, Colors.blue, isDark),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildMetricCard('Revenue', '\$12,400', Icons.monetization_on_outlined, Colors.amber, isDark),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Create Event Section
            Text(
              'Publish New Hackathon',
              style: AppTypography.h3(isDark: isDark).copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            GlassContainer(
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    CustomTextField(
                      controller: _titleController,
                      labelText: 'Hackathon Event Title',
                      hintText: 'Generative AI Challenge 2026',
                      prefixIcon: Icons.emoji_events_outlined,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter event title';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    CustomTextField(
                      controller: _prizeController,
                      labelText: 'Prize Pool Description',
                      hintText: '\$50,000 Cash + Cloud Credits',
                      prefixIcon: Icons.card_giftcard_outlined,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please describe prize pool';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    CustomTextField(
                      controller: _tagsController,
                      labelText: 'Keywords / Tags',
                      hintText: 'LLMs, Flutter, LangChain',
                      prefixIcon: Icons.tag,
                    ),
                    const SizedBox(height: 24),
                    PremiumButton(
                      text: 'Create & Launch Event',
                      isLoading: _isCreatingEvent,
                      onPressed: _createNewHackathon,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricCard(String label, String value, IconData icon, Color color, bool isDark) {
    return PremiumCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                value,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              Icon(icon, color: color, size: 20),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
            ),
          ),
        ],
      ),
    );
  }
}
