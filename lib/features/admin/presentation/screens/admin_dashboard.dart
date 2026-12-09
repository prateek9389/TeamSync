import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/premium_card.dart';
import '../../../../core/widgets/glass_container.dart';
import '../../../../core/utils/app_responsive.dart';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({Key? key}) : super(key: key);

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  final List<Map<String, String>> _moderationTickets = [
    {
      'id': '1',
      'target': 'Alex Rivera',
      'reason': 'Spam post details regarding fast_deploy package.',
      'date': '1 hour ago',
    },
    {
      'id': '2',
      'target': 'PayFlow Finance',
      'reason': 'Alleged copyright infringements on Stripe integrations.',
      'date': '3 hours ago',
    },
  ];

  void _resolveTicket(String id) {
    setState(() {
      _moderationTickets.removeWhere((t) => t['id'] == id);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Moderation ticket resolved.'), backgroundColor: AppColors.success),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Platform Stats Row
            Row(
              children: [
                Expanded(
                  child: _buildPlatformStat('Total Users', '1,489', Icons.people, AppColors.primary, isDark),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildPlatformStat('Total Teams', '312', Icons.group, AppColors.secondary, isDark),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildPlatformStat('Reports', '${_moderationTickets.length}', Icons.warning_amber, AppColors.error, isDark),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildPlatformStat('Server Health', '99.98%', Icons.dns, AppColors.success, isDark),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Moderation Queue
            Text(
              'Moderation Queue',
              style: AppTypography.h3(isDark: isDark).copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            if (_moderationTickets.isEmpty)
              PremiumCard(
                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: Center(
                    child: Text('Moderation queue is empty.', style: TextStyle(color: Colors.grey)),
                  ),
                ),
              )
            else
              ..._moderationTickets.map((ticket) {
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
                              ticket['target']!,
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                            ),
                            Text(
                              ticket['date']!,
                              style: const TextStyle(fontSize: 10, color: Colors.grey),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          ticket['reason']!,
                          style: TextStyle(
                            fontSize: 12,
                            color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            TextButton(
                              onPressed: () => _resolveTicket(ticket['id']!),
                              child: const Text('Dismiss', style: TextStyle(color: Colors.grey)),
                            ),
                            const SizedBox(width: 12),
                            ElevatedButton(
                              onPressed: () => _resolveTicket(ticket['id']!),
                              style: ElevatedButton.styleFrom(backgroundColor: AppColors.error, foregroundColor: Colors.white),
                              child: const Text('Take Action', style: TextStyle(fontWeight: FontWeight.bold)),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                );
              }).toList(),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildPlatformStat(String label, String value, IconData icon, Color color, bool isDark) {
    return PremiumCard(
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 10,
                    color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
