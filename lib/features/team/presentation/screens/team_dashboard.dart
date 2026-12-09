import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/premium_card.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../../../core/widgets/glass_container.dart';
import '../../../../core/providers/app_state_provider.dart';
import '../../../../core/constants/dummy_data.dart';
import '../../../team_details/presentation/screens/team_details_screen.dart';
import 'manage_applications_screen.dart';
import '../../../../core/utils/app_responsive.dart';

class TeamDashboardScreen extends StatefulWidget {
  const TeamDashboardScreen({Key? key}) : super(key: key);

  @override
  State<TeamDashboardScreen> createState() => _TeamDashboardScreenState();
}

class _TeamDashboardScreenState extends State<TeamDashboardScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Map<String, dynamic>> _teamTasks = [
    {'title': 'Integrate ESCROW Stripe API', 'status': 'In Progress', 'assignee': 'Prateek Sharma'},
    {'title': 'Draft VC Pitch Deck slides', 'status': 'Review', 'assignee': 'Siddharth Roy'},
    {'title': 'Design high-fidelity user flows', 'status': 'Done', 'assignee': 'Kiara Advani'},
  ];

  final List<Map<String, String>> _meetings = [
    {'title': 'Milestone Review Standup', 'time': 'Today, 4:00 PM'},
    {'title': 'VC Pitch Demo Practice', 'time': 'July 2, 10:30 AM'}
  ];

  final List<Map<String, String>> _announcements = [
    {'title': 'Hackathon submission deadline extended by 24 hours!', 'date': 'Today'},
    {'title': 'Weekly standup time moved to 4 PM.', 'date': 'Yesterday'}
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final state = Provider.of<AppStateProvider>(context);
    final r = AppResponsive.of(context);

    // Split teams into led by me and member of
    final userLedTeams = state.teams.where((t) => t.leader.id == state.currentUser.id).toList();
    final memberTeams = state.teams.where((t) => t.members.any((m) => m.id == state.currentUser.id) && t.leader.id != state.currentUser.id).toList();

    return Scaffold(
      appBar: CustomAppBar(
        title: 'Team Dashboard',
        actions: [
          IconButton(
            icon: const Icon(Icons.manage_accounts_outlined),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ManageApplicationsScreen(
                    teamId: userLedTeams.isNotEmpty ? userLedTeams.first.id : 'team_1',
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: r.constrained(Column(
        children: [
          // Tab selector bar
          Container(
            margin: EdgeInsets.symmetric(horizontal: r.horizontalPadding, vertical: 12),
            decoration: BoxDecoration(
              color: isDark ? AppColors.cardDark : Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isDark ? AppColors.borderDark : AppColors.borderLight,
              ),
            ),
            child: TabBar(
              controller: _tabController,
              indicatorSize: TabBarIndicatorSize.tab,
              dividerColor: Colors.transparent,
              indicator: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(14),
              ),
              labelColor: Colors.white,
              unselectedLabelColor: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
              labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
              tabs: const [
                Tab(text: 'My Teams'),
                Tab(text: 'Workspace'),
                Tab(text: 'Analytics'),
              ],
            ),
          ),
          // Tab views
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildMyTeamsTab(userLedTeams, memberTeams, isDark, r),
                _buildWorkspaceTab(isDark, r),
                _buildAnalyticsTab(isDark),
              ],
            ),
          ),
        ],
      )),
    );
  }

  Widget _buildMyTeamsTab(List<TeamModel> userLed, List<TeamModel> memberTeams, bool isDark, AppResponsive r) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: r.horizontalPadding, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSummaryCards(userLed.length, memberTeams.length, isDark),
          const SizedBox(height: 12),
          _buildSectionHeader('Teams You Lead', userLed.length, isDark),
          if (userLed.isEmpty)
            _buildEmptyTeamCard('You are not leading any team yet.', isDark)
          else
            ...userLed.map((team) => _buildTeamCard(context, team, true, isDark)),
          const SizedBox(height: 20),
          _buildSectionHeader('Collaborations', memberTeams.length, isDark),
          if (memberTeams.isEmpty)
            _buildEmptyTeamCard('You have not joined any team as a member yet.', isDark)
          else
            ...memberTeams.map((team) => _buildTeamCard(context, team, false, isDark)),
        ],
      ),
    );
  }

  Widget _buildWorkspaceTab(bool isDark, AppResponsive r) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: r.horizontalPadding, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Project Milestones
          const Text('ACTIVE TEAM TASKS', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey)),
          const SizedBox(height: 8),
          ..._teamTasks.map((t) {
            return Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                title: Text(t['title'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                subtitle: Text('Assignee: ${t['assignee']}'),
                trailing: Chip(
                  label: Text(t['status'], style: const TextStyle(fontSize: 9)),
                  backgroundColor: t['status'] == 'Done' ? AppColors.success.withOpacity(0.15) : AppColors.primary.withOpacity(0.15),
                ),
              ),
            );
          }).toList(),
          const SizedBox(height: 20),
          // Meetings & Calendar schedules
          const Text('UPCOMING EVENTS & MEETINGS', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey)),
          const SizedBox(height: 8),
          ..._meetings.map((m) {
            return Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: const Icon(Icons.videocam, color: AppColors.accent),
                title: Text(m['title']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                subtitle: Text(m['time']!),
                trailing: TextButton(onPressed: () {}, child: const Text('Join')),
              ),
            );
          }).toList(),
          const SizedBox(height: 20),
          // Shared Notes
          const Text('ANNOUNCEMENTS & SHARED NOTES', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey)),
          const SizedBox(height: 8),
          ..._announcements.map((a) {
            return Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isDark ? AppColors.cardDark : Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: isDark ? AppColors.borderDark : AppColors.borderLight),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Announcements', style: TextStyle(fontSize: 9, color: AppColors.primary, fontWeight: FontWeight.bold)),
                      Text(a['date']!, style: const TextStyle(fontSize: 9, color: Colors.grey)),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(a['title']!, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
                ],
              ),
            );
          }).toList()
        ],
      ),
    );
  }

  Widget _buildAnalyticsTab(bool isDark) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('TEAM ANALYTICS PERFORMANCE', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey)),
          const SizedBox(height: 12),
          GlassContainer(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Productivity Metric', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                      Text('High 🔥', style: TextStyle(color: AppColors.success, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const LinearProgressIndicator(value: 0.82, valueColor: AlwaysStoppedAnimation<Color>(AppColors.success)),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Tasks Completed: 12/15', style: TextStyle(fontSize: 11, color: isDark ? Colors.white70 : Colors.black87)),
                      const Text('Milestone Index: 88%', style: TextStyle(fontSize: 11)),
                    ],
                  )
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Text('ADMIN CONTROLS', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey)),
          const SizedBox(height: 12),
          ListTile(
            leading: const Icon(Icons.edit, color: AppColors.primary),
            title: const Text('Edit Active Team Templates', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
            trailing: const Icon(Icons.arrow_forward_ios, size: 14),
            onTap: () {},
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.delete_outline, color: AppColors.error),
            title: const Text('Disband / Archive Completed Teams', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
            trailing: const Icon(Icons.arrow_forward_ios, size: 14),
            onTap: () {},
          )
        ],
      ),
    );
  }

  Widget _buildSummaryCards(int ledCount, int memberCount, bool isDark) {
    return Row(
      children: [
        Expanded(
          child: PremiumCard(
            gradient: AppColors.primaryGradient,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.stars, color: Colors.white, size: 28),
                const SizedBox(height: 16),
                Text(
                  '$ledCount',
                  style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
                ),
                Text(
                  'Teams Managed',
                  style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 12),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: PremiumCard(
            gradient: AppColors.accentGradient,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.handshake_outlined, color: Colors.white, size: 28),
                const SizedBox(height: 16),
                Text(
                  '$memberCount',
                  style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
                ),
                Text(
                  'Collaborations',
                  style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 12),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSectionHeader(String title, int count, bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: isDark ? Colors.white10 : Colors.black12,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              '$count',
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyTeamCard(String message, bool isDark) {
    return PremiumCard(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Icon(Icons.group_work_outlined, size: 48, color: Colors.grey),
            const SizedBox(height: 16),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.grey, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTeamCard(BuildContext context, TeamModel team, bool isLeader, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: PremiumCard(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => TeamDetailsScreen(teamId: team.id),
            ),
          );
        },
        child: Row(
          children: [
            CircleAvatar(
              radius: 26,
              backgroundImage: NetworkImage(team.logo),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          team.name,
                          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (isLeader)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: AppColors.accent.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Text(
                            'Leader',
                            style: TextStyle(color: AppColors.accent, fontSize: 8, fontWeight: FontWeight.bold),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    team.description,
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.people, size: 14, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text(
                        '${team.members.length} members',
                        style: const TextStyle(fontSize: 11, color: Colors.grey),
                      ),
                      const SizedBox(width: 12),
                      const Icon(Icons.bookmark_outline, size: 14, color: Colors.grey),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          team.projectType,
                          style: const TextStyle(fontSize: 11, color: Colors.grey),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
