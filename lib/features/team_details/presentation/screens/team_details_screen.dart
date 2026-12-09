import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/premium_card.dart';
import '../../../../core/widgets/premium_button.dart';
import '../../../../core/widgets/glass_container.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../core/providers/app_state_provider.dart';
import '../../../../core/constants/dummy_data.dart';
import '../../../profile/presentation/screens/profile_screen.dart';
import '../../../chat/presentation/screens/chat_room_screen.dart';

class TeamDetailsScreen extends StatelessWidget {
  final String teamId;

  const TeamDetailsScreen({
    Key? key,
    required this.teamId,
  }) : super(key: key);

  void _showApplyDialog(BuildContext context, TeamModel team) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final roleController = TextEditingController();
    final noteController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          backgroundColor: isDark ? AppColors.bgDark : AppColors.bgLight,
          title: Text(
            'Apply to ${team.name}',
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomTextField(
                controller: roleController,
                labelText: 'Desired Role',
                hintText: 'UI Designer, Backend Eng...',
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: noteController,
                labelText: 'Introduce Yourself',
                hintText: 'I have built 3 Flutter apps and...',
                maxLines: 3,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel', style: TextStyle(color: AppColors.error)),
            ),
            ElevatedButton(
              onPressed: () {
                final role = roleController.text.trim();
                final note = noteController.text.trim();
                if (role.isNotEmpty && note.isNotEmpty) {
                  Provider.of<AppStateProvider>(context, listen: false)
                      .submitApplication(team.id, role, note);
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Application submitted successfully!'), backgroundColor: AppColors.success),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
              ),
              child: const Text('Submit Application'),
            ),
          ],
        );
      },
    );
  }

  void _showInviteDialog(BuildContext context, TeamModel team) {
    final nameController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Text('Invite Teammate'),
          content: CustomTextField(
            controller: nameController,
            labelText: 'Developer Username or Email',
            hintText: 'alex.rivera@stanford.edu',
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Invitation sent to ${nameController.text}!'), backgroundColor: AppColors.success),
                );
              },
              child: const Text('Send Invite'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final state = Provider.of<AppStateProvider>(context);

    // Get active team details
    final team = state.teams.firstWhere((t) => t.id == teamId, orElse: () => state.teams.first);
    
    // Check membership statuses
    final isLeader = team.leader.id == state.currentUser.id;
    final isMember = team.members.any((m) => m.id == state.currentUser.id);
    final isBookmarked = state.isTeamBookmarked(teamId);

    return DefaultTabController(
      length: 4,
      child: Scaffold(
        backgroundColor: isDark ? AppColors.bgDark : AppColors.bgLight,
        body: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) {
            return [
              SliverAppBar(
                expandedHeight: 200,
                pinned: true,
                flexibleSpace: FlexibleSpaceBar(
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(team.logo, fit: BoxFit.cover),
                      Container(color: Colors.black45),
                    ],
                  ),
                  title: Text(team.name, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 16)),
                ),
                actions: [
                  if (isLeader)
                    IconButton(
                      icon: const Icon(Icons.person_add_alt_outlined, color: Colors.white),
                      onPressed: () => _showInviteDialog(context, team),
                    ),
                  IconButton(
                    icon: Icon(isBookmarked ? Icons.bookmark : Icons.bookmark_border, color: Colors.white),
                    onPressed: () => state.toggleBookmarkTeam(teamId),
                  ),
                ],
              ),
              SliverPersistentHeader(
                pinned: true,
                delegate: _SliverAppBarDelegate(
                  TabBar(
                    isScrollable: true,
                    tabAlignment: TabAlignment.start,
                    labelColor: AppColors.primary,
                    unselectedLabelColor: Colors.grey,
                    indicatorColor: AppColors.primary,
                    tabs: const [
                      Tab(text: 'Overview'),
                      Tab(text: 'Timeline'),
                      Tab(text: 'Gallery'),
                      Tab(text: 'Analytics'),
                    ],
                  ),
                ),
              ),
            ];
          },
          body: TabBarView(
            children: [
              _buildOverviewTab(context, team, isLeader, isMember, isDark),
              _buildTimelineTab(isDark),
              _buildGalleryTab(isDark),
              _buildAnalyticsTab(isDark),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOverviewTab(BuildContext context, TeamModel team, bool isLeader, bool isMember, bool isDark) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildInfoCol(Icons.category_outlined, 'Project Type', team.projectType),
              _buildInfoCol(Icons.people_alt_outlined, 'Capacity', '${team.members.length} / ${team.maxMembers}'),
              _buildInfoCol(Icons.security_outlined, 'Visibility', team.visibility),
            ],
          ),
          const SizedBox(height: 24),
          PremiumCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Project Description', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                const SizedBox(height: 8),
                Text(
                  team.description,
                  style: TextStyle(
                    fontSize: 13,
                    color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          PremiumCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Looking For Skills', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: team.requiredSkills.map((skill) {
                    return Chip(
                      label: Text(skill),
                      backgroundColor: AppColors.accent.withOpacity(0.12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      side: const BorderSide(color: AppColors.accent, width: 0.5),
                      labelStyle: const TextStyle(fontSize: 12, color: AppColors.accent, fontWeight: FontWeight.bold),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _buildMembersList(context, team, isDark),
          const SizedBox(height: 24),
          if (isLeader || isMember) ...[
            SizedBox(
              width: double.infinity,
              child: PremiumButton(
                text: 'Open Team Workspace Chat',
                icon: Icons.chat_bubble_outline,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ChatRoomScreen(channelId: 'chat_2')),
                  );
                },
              ),
            ),
            if (!isLeader) ...[
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Left team sync room successfully.'), backgroundColor: AppColors.error),
                    );
                  },
                  icon: const Icon(Icons.logout, color: AppColors.error),
                  label: const Text('Leave Team', style: TextStyle(color: AppColors.error)),
                ),
              )
            ]
          ] else
            SizedBox(
              width: double.infinity,
              child: PremiumButton(
                text: 'Apply to Join Team',
                icon: Icons.assignment_outlined,
                onPressed: () => _showApplyDialog(context, team),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildTimelineTab(bool isDark) {
    final List<Map<String, String>> timeline = [
      {'title': 'UI Prototyping Finalized', 'date': 'July 2nd', 'status': 'Completed'},
      {'title': 'Escrow Stripe API Integration', 'date': 'July 5th', 'status': 'Pending'},
      {'title': 'VC Pitch Demo Mock Run', 'date': 'July 8th', 'status': 'Planned'},
    ];
    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: timeline.length,
      itemBuilder: (context, index) {
        final step = timeline[index];
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                CircleAvatar(
                  radius: 8,
                  backgroundColor: step['status'] == 'Completed' ? AppColors.success : AppColors.primary,
                ),
                if (index < timeline.length - 1)
                  Container(width: 2, height: 50, color: Colors.grey.withOpacity(0.3)),
              ],
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(step['title']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                  Text('${step['date']} • Status: ${step['status']}', style: const TextStyle(fontSize: 11, color: Colors.grey)),
                  const SizedBox(height: 24),
                ],
              ),
            )
          ],
        );
      },
    );
  }

  Widget _buildGalleryTab(bool isDark) {
    final List<String> gallery = [
      'https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?w=200',
      'https://images.unsplash.com/photo-1579546929518-9e396f3cc809?w=200',
      'https://images.unsplash.com/photo-1557683316-973673baf926?w=200',
    ];
    return GridView.builder(
      padding: const EdgeInsets.all(20),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: gallery.length,
      itemBuilder: (context, index) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.network(gallery[index], fit: BoxFit.cover),
        );
      },
    );
  }

  Widget _buildAnalyticsTab(bool isDark) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('COMMIT VELOCITY', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey)),
          const SizedBox(height: 12),
          GlassContainer(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Developer Contributions', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                      Text('Active 🔥', style: TextStyle(color: AppColors.success, fontWeight: FontWeight.bold, fontSize: 11)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const LinearProgressIndicator(value: 0.75, valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary)),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('75% Milestones Met', style: TextStyle(fontSize: 11, color: isDark ? Colors.white70 : Colors.black87)),
                      const Text('Sprint velocity: 4.8pt', style: TextStyle(fontSize: 11)),
                    ],
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildInfoCol(IconData icon, String label, String value) {
    return Column(
      children: [
        Icon(icon, color: AppColors.primary, size: 24),
        const SizedBox(height: 6),
        Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey)),
        const SizedBox(height: 2),
        Text(value, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildMembersList(BuildContext context, TeamModel team, bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Active Members & Roles', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
            Text('${team.members.length} member(s)', style: const TextStyle(fontSize: 12, color: Colors.grey)),
          ],
        ),
        const SizedBox(height: 12),
        // Leader
        _buildMemberRow(context, team.leader, 'Team Leader', true, isDark),
        const Divider(),
        // Members
        ...team.members.where((m) => m.id != team.leader.id).map((member) {
          return Column(
            children: [
              _buildMemberRow(context, member, 'Co-Founder Developer', false, isDark),
              const Divider(),
            ],
          );
        }).toList(),
      ],
    );
  }

  Widget _buildMemberRow(BuildContext context, DeveloperModel member, String roleLabel, bool isLeader, bool isDark) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => ProfileScreen(developerId: member.id)),
          );
        },
        child: CircleAvatar(
          radius: 20,
          backgroundImage: NetworkImage(member.avatar),
        ),
      ),
      title: Text(member.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5)),
      subtitle: Text(member.role, style: const TextStyle(fontSize: 11, color: Colors.grey)),
      trailing: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: isLeader ? AppColors.accent.withOpacity(0.12) : Colors.transparent,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(
          roleLabel,
          style: TextStyle(
            color: isLeader ? AppColors.accent : Colors.grey,
            fontSize: 9,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar tabBar;

  _SliverAppBarDelegate(this.tabBar);

  @override
  double get minExtent => tabBar.preferredSize.height;
  @override
  double get maxExtent => tabBar.preferredSize.height;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      color: isDark ? AppColors.bgDark : AppColors.bgLight,
      child: tabBar,
    );
  }

  @override
  bool shouldRebuild(covariant _SliverAppBarDelegate oldDelegate) {
    return false;
  }
}
