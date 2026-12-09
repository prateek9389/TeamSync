import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/premium_card.dart';
import '../../../../core/widgets/glass_container.dart';
import '../../../../core/providers/app_state_provider.dart';
import '../../../../core/constants/dummy_data.dart';
import '../../../profile/presentation/screens/profile_screen.dart';

class ManageApplicationsScreen extends StatelessWidget {
  final String teamId;

  const ManageApplicationsScreen({
    Key? key,
    required this.teamId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final state = Provider.of<AppStateProvider>(context);

    // Get active team details
    final team = state.teams.firstWhere((t) => t.id == teamId);
    final pendingApps = team.applications.where((a) => a.status == 'Pending').toList();

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text('Applications'),
            Text(
              team.name,
              style: TextStyle(
                fontSize: 11,
                color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
              ),
            ),
          ],
        ),
      ),
      body: pendingApps.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.assignment_turned_in_outlined, size: 54, color: isDark ? Colors.white24 : Colors.black26),
                  const SizedBox(height: 16),
                  Text(
                    'No pending applications',
                    style: AppTypography.h3(isDark: isDark).copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'We will notify you when developers apply.',
                    style: AppTypography.bodySmall(isDark: isDark),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(20.0),
              itemCount: pendingApps.length,
              itemBuilder: (context, index) {
                final app = pendingApps[index];
                final dev = app.applicant;

                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: PremiumCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => ProfileScreen(developerId: dev.id)),
                                );
                              },
                              child: CircleAvatar(
                                radius: 24,
                                backgroundImage: NetworkImage(dev.avatar),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    dev.name,
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                      color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                                    ),
                                  ),
                                  Text(
                                    dev.role,
                                    style: const TextStyle(
                                      color: AppColors.primary,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.open_in_new, size: 18),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => ProfileScreen(developerId: dev.id)),
                                );
                              },
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: isDark ? AppColors.bgDark : const Color(0xFFF8FAFC),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Role Applied: ${app.roleApplied}',
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.accent),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                '"${app.note}"',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontStyle: FontStyle.italic,
                                  color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        // Skills Chips
                        Wrap(
                          spacing: 4,
                          runSpacing: 4,
                          children: dev.skills.take(4).map((skill) {
                            return Chip(
                              label: Text(skill),
                              padding: EdgeInsets.zero,
                              visualDensity: VisualDensity.compact,
                              labelStyle: const TextStyle(fontSize: 10),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            TextButton(
                              onPressed: () {
                                state.handleApplicationStatus(teamId, app.id, 'Rejected');
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Application declined.'), backgroundColor: AppColors.error),
                                );
                              },
                              child: const Text('Decline', style: TextStyle(color: AppColors.error)),
                            ),
                            const SizedBox(width: 12),
                            ElevatedButton(
                              onPressed: () {
                                state.handleApplicationStatus(teamId, app.id, 'Accepted');
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Application approved!'), backgroundColor: AppColors.success),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.success,
                                foregroundColor: Colors.white,
                              ),
                              child: const Text('Approve', style: TextStyle(fontWeight: FontWeight.bold)),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
