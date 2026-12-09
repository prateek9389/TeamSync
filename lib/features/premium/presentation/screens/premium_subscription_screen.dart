import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/premium_card.dart';
import '../../../../core/widgets/premium_button.dart';

class PremiumSubscriptionScreen extends StatelessWidget {
  const PremiumSubscriptionScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Premium Plan'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Glowing promo banner
            _buildPromoHeader(isDark),
            const SizedBox(height: 32),

            // Plan Cards side-by-side or column
            _buildTierCard(
              title: 'Hobbyist Free',
              price: '\$0',
              subtitle: 'Perfect for students & single hackers',
              features: [
                'AI match matching limits (5/day)',
                'Participate in standard Hackathons',
                'Create up to 2 team workspaces',
                'Standard direct messages'
              ],
              buttonText: 'Current Plan',
              isPopular: false,
              isDark: isDark,
              onPressed: null,
            ),
            const SizedBox(height: 16),
            _buildTierCard(
              title: 'Co-Founding Pro',
              price: '\$9.99/mo',
              subtitle: 'Ideal for startups, founders, & professionals',
              features: [
                'Unlimited AI match recommendations',
                'Accelerator Co-Founder connect',
                'Unlimited active team task boards',
                'Priority portfolio verified badge',
                '24/7 AI Career Assistant access'
              ],
              buttonText: 'Upgrade To Pro',
              isPopular: true,
              isDark: isDark,
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Simulated payment processor checkout...'), backgroundColor: AppColors.success),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPromoHeader(bool isDark) {
    return Column(
      children: [
        const Icon(Icons.stars, color: AppColors.accent, size: 54),
        const SizedBox(height: 16),
        Text(
          'Unlock TeamSync Pro',
          style: AppTypography.h1(isDark: isDark).copyWith(fontSize: 28, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        Text(
          'Get verified, pitch direct to VCs, and sync your skills with leading accelerators globally.',
          style: TextStyle(fontSize: 13, color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildTierCard({
    required String title,
    required String price,
    required String subtitle,
    required List<String> features,
    required String buttonText,
    required bool isPopular,
    required bool isDark,
    required VoidCallback? onPressed,
  }) {
    return PremiumCard(
      border: Border.all(
        color: isPopular ? AppColors.primary : (isDark ? AppColors.borderDark : AppColors.borderLight),
        width: isPopular ? 2 : 1,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (isPopular)
            Align(
              alignment: Alignment.centerRight,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(8)),
                child: const Text('MOST POPULAR', style: TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold)),
              ),
            ),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 4),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(price, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 32)),
              const SizedBox(width: 4),
              if (price != '\$0') const Text('/month', style: TextStyle(color: Colors.grey, fontSize: 13)),
            ],
          ),
          const SizedBox(height: 4),
          Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.grey)),
          const SizedBox(height: 20),
          Divider(color: isDark ? AppColors.borderDark : AppColors.borderLight),
          const SizedBox(height: 16),
          ...features.map((feat) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 10.0),
              child: Row(
                children: [
                  const Icon(Icons.check_circle_outline, color: AppColors.success, size: 16),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      feat,
                      style: const TextStyle(fontSize: 12.5),
                    ),
                  )
                ],
              ),
            );
          }).toList(),
          const SizedBox(height: 20),
          PremiumButton(
            text: buttonText,
            isSecondary: !isPopular,
            onPressed: onPressed ?? () {},
          ),
        ],
      ),
    );
  }
}
