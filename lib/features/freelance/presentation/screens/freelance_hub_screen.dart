import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/premium_card.dart';
import '../../../../core/widgets/glass_container.dart';
import '../../../../core/widgets/premium_button.dart';
import '../../../../core/widgets/custom_text_field.dart';

class FreelanceHubScreen extends StatefulWidget {
  const FreelanceHubScreen({Key? key}) : super(key: key);

  @override
  State<FreelanceHubScreen> createState() => _FreelanceHubScreenState();
}

class _FreelanceHubScreenState extends State<FreelanceHubScreen> {
  final List<Map<String, dynamic>> _gigs = [
    {
      'title': 'Flutter Frontend Custom E-Commerce Application',
      'client': 'Aura Retail Ltd.',
      'budget': '\$4,500',
      'timeline': '6 Weeks',
      'skills': ['Flutter SDK', 'Stripe payments', 'Responsive Design'],
      'desc': 'Rebuild aura-shopping catalog and checkout screens using Material 3 UI widgets. Highly premium fluid animations needed.',
    },
    {
      'title': 'Fine-tune local Llama3-8B model for Customer Service',
      'client': 'Nexus Support Inc.',
      'budget': '\$3,200',
      'timeline': '4 Weeks',
      'skills': ['Python', 'PyTorch', 'HuggingFace', 'FastAPI'],
      'desc': 'Optimize a custom chat classifier model on private server logs and expose endpoint via API wrapper container.',
    }
  ];

  void _showBidSheet(BuildContext context, Map<String, dynamic> gig, bool isDark) {
    final bidController = TextEditingController();
    final timelineController = TextEditingController();
    final coverLetterController = TextEditingController();
    bool isSubmitting = false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Submit Bid Proposal',
                      style: AppTypography.h3(isDark: isDark).copyWith(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      gig['title'] as String,
                      style: TextStyle(fontSize: 12, color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: CustomTextField(
                            controller: bidController,
                            labelText: 'Your Bid Price',
                            hintText: '\$4,000',
                            prefixIcon: Icons.monetization_on_outlined,
                            keyboardType: TextInputType.number,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: CustomTextField(
                            controller: timelineController,
                            labelText: 'Duration Estimate',
                            hintText: 'e.g. 5 Weeks',
                            prefixIcon: Icons.calendar_today_outlined,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    CustomTextField(
                      controller: coverLetterController,
                      labelText: 'Proposal Cover Letter',
                      hintText: 'Describe your previous experience with similar projects...',
                      maxLines: 3,
                    ),
                    const SizedBox(height: 24),
                    PremiumButton(
                      text: 'Submit Bid Proposal',
                      isLoading: isSubmitting,
                      onPressed: () {
                        if (bidController.text.isNotEmpty && coverLetterController.text.isNotEmpty) {
                          setModalState(() => isSubmitting = true);
                          Future.delayed(const Duration(seconds: 1), () {
                            if (mounted) {
                              setModalState(() => isSubmitting = false);
                              Navigator.pop(context);
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Bid proposal successfully submitted!'), backgroundColor: AppColors.success),
                              );
                            }
                          });
                        }
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Freelance Hub'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Top Escrow Promo
            _buildPromoHeader(isDark),
            const SizedBox(height: 24),

            // Active contracts
            Text(
              'Active Work Escrows',
              style: AppTypography.h3(isDark: isDark).copyWith(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _buildEscrowList(isDark),

            const SizedBox(height: 24),

            // Browse freelance Gigs
            Text(
              'Open Outsourcing Gigs',
              style: AppTypography.h3(isDark: isDark).copyWith(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            ..._gigs.map((gig) => _buildGigCard(context, gig, isDark)),
          ],
        ),
      ),
    );
  }

  Widget _buildPromoHeader(bool isDark) {
    return PremiumCard(
      gradient: AppColors.primaryGradient,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.wallet, color: Colors.white, size: 36),
          const SizedBox(height: 12),
          const Text(
            'Secure Milestones Escrows',
            style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Text(
            'Apply to verified outsourcing gigs. Payments are secured in multi-sig milestone contracts and released automatically upon code approvals.',
            style: TextStyle(color: Colors.white.withOpacity(0.85), fontSize: 12, height: 1.5),
          ),
        ],
      ),
    );
  }

  Widget _buildEscrowList(bool isDark) {
    return PremiumCard(
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.success.withOpacity(0.12),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.check_circle_outline, color: AppColors.success, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Aura Retail - Milestone 1', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                Text('Status: Approved. Payout of \$1,500 released.', style: TextStyle(fontSize: 11, color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight)),
              ],
            ),
          ),
          const Icon(Icons.receipt_long, color: AppColors.primary, size: 20),
        ],
      ),
    );
  }

  Widget _buildGigCard(BuildContext context, Map<String, dynamic> gig, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: PremiumCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    gig['title'] as String,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                  ),
                ),
                Text(
                  gig['budget'] as String,
                  style: const TextStyle(color: AppColors.success, fontWeight: FontWeight.bold, fontSize: 15),
                ),
              ],
            ),
            const SizedBox(height: 2),
            Text(
              'Client: ${gig['client']} • Duration: ${gig['timeline']}',
              style: TextStyle(fontSize: 11.5, color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight),
            ),
            const SizedBox(height: 10),
            Text(
              gig['desc'] as String,
              style: TextStyle(fontSize: 12.5, color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight, height: 1.4),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: (gig['skills'] as List<String>).map((skill) {
                return Chip(
                  label: Text(skill),
                  padding: EdgeInsets.zero,
                  visualDensity: VisualDensity.compact,
                  backgroundColor: isDark ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9),
                  labelStyle: const TextStyle(fontSize: 10),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: PremiumButton(
                text: 'Apply & Place Bid Proposal',
                height: 44,
                borderRadius: 14,
                onPressed: () => _showBidSheet(context, gig, isDark),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
