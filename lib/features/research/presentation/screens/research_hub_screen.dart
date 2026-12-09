import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/premium_card.dart';
import '../../../../core/widgets/glass_container.dart';

class ResearchHubScreen extends StatelessWidget {
  const ResearchHubScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final List<Map<String, dynamic>> papers = [
      {
        'title': 'Optimizing LLM Quantization Pipelines for Edge Hardware',
        'journal': 'IEEE Transactions on Neural Networks 2026',
        'authors': 'M. Vance, P. Sharma, D. Chen',
        'citations': '24 citations',
      },
      {
        'title': 'Zero-Latency Stream Routing in Cross-Platform Frameworks',
        'journal': 'ACM Mobile Computing Review 2025',
        'authors': 'A. Rivera, P. Sharma',
        'citations': '12 citations',
      }
    ];

    final List<Map<String, dynamic>> projects = [
      {
        'title': 'Autonomous Navigation Systems in Indoor Drone Clusters',
        'lab': 'MIT Robotics Lab & Intel Research',
        'advisor': 'Dr. Robert Chen',
        'vacancies': 'Looking for C++/Go Developers',
        'field': 'Embedded Systems & ML',
      },
      {
        'title': 'Socio-Economic Modeling of Deflationary Web3 Liquidity Pools',
        'lab': 'Stanford Computational Finance Center',
        'advisor': 'Dr. Sarah Vance',
        'vacancies': 'Looking for Python/Solidity Researchers',
        'field': 'Fintech & Blockchains',
      }
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Research Hub'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Top Promo
            _buildPromoHeader(isDark),
            const SizedBox(height: 24),

            // Active lab vacancies
            Text(
              'Active Lab Vacancies',
              style: AppTypography.h3(isDark: isDark).copyWith(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            ...projects.map((p) => _buildProjectCard(p, isDark)),
            
            const SizedBox(height: 24),

            // Peer-reviewed papers list
            Text(
              'Featured Member Publications',
              style: AppTypography.h3(isDark: isDark).copyWith(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            ...papers.map((paper) => _buildPaperCard(paper, isDark)),
          ],
        ),
      ),
    );
  }

  Widget _buildPromoHeader(bool isDark) {
    return PremiumCard(
      gradient: AppColors.accentGradient,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.school, color: Colors.white, size: 36),
          const SizedBox(height: 12),
          const Text(
            'Sync Academic Research Teams',
            style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Text(
            'Find student co-authors, join advisor-led university projects, publish papers, or co-submit applications to ACM/IEEE conferences.',
            style: TextStyle(color: Colors.white.withOpacity(0.85), fontSize: 12, height: 1.5),
          ),
        ],
      ),
    );
  }

  Widget _buildProjectCard(Map<String, dynamic> p, bool isDark) {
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
                    p['title'] as String,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    p['field'] as String,
                    style: const TextStyle(color: AppColors.primary, fontSize: 9, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              p['lab'] as String,
              style: const TextStyle(color: AppColors.accent, fontSize: 11, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Advisor: ${p['advisor']}',
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF1E293B) : const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: isDark ? AppColors.borderDark : AppColors.borderLight),
              ),
              child: Row(
                children: [
                  const Icon(Icons.info_outline, size: 14, color: AppColors.warning),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      p['vacancies'] as String,
                      style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: AppColors.warning),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaperCard(Map<String, dynamic> paper, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: PremiumCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              paper['title'] as String,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            const SizedBox(height: 4),
            Text(
              paper['journal'] as String,
              style: const TextStyle(color: AppColors.primary, fontSize: 11, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  paper['authors'] as String,
                  style: const TextStyle(fontSize: 11, color: Colors.grey),
                ),
                Text(
                  paper['citations'] as String,
                  style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.success),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
