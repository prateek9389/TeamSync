import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/premium_card.dart';
import '../../../../core/widgets/premium_button.dart';
import '../../../../core/widgets/glass_container.dart';
import '../../../../core/providers/app_state_provider.dart';
import '../../../../core/constants/dummy_data.dart';
import 'edit_profile_screen.dart';
import '../../organization/presentation/screens/org_dashboard.dart';
import '../../admin/presentation/screens/admin_dashboard.dart';
import '../../../settings/presentation/screens/settings_screen.dart';
import '../../../chat/presentation/screens/chat_room_screen.dart';
import '../../../../core/utils/app_responsive.dart';

class ProfileScreen extends StatelessWidget {
  final String? developerId;

  const ProfileScreen({
    Key? key,
    this.developerId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final state = Provider.of<AppStateProvider>(context);
    final r = AppResponsive.of(context);

    // Determine target developer profile
    final isMe = developerId == null || developerId == 'current_user';
    final dev = isMe
        ? state.currentUser
        : state.developers.firstWhere((d) => d.id == developerId, orElse: () => state.currentUser);

    return Scaffold(
      body: SingleChildScrollView(
        child: r.constrained(Column(
          children: [
            // Parallax Cover & Header
            _buildProfileHeader(context, dev, isMe, isDark),
            
            // Statistics Counter Row
            _buildProfileStatsRow(dev, isDark),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: r.horizontalPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 16),
                  // About/Bio Card
                  _buildAboutCard(dev, isDark),
                  const SizedBox(height: 16),

                  // XP Level Progress Card
                  _buildXPProgressCard(dev, isDark),
                  const SizedBox(height: 16),

                  // Professional Connections Social
                  _buildSocialChannels(context, dev, isDark),
                  const SizedBox(height: 16),

                  // Badges list
                  _buildBadgesGrid(dev, isDark),
                  const SizedBox(height: 16),

                  // Skills & Interests
                  _buildSkillsCard(dev, isDark),
                  const SizedBox(height: 16),

                  // Work History
                  _buildExperienceTimeline(dev, isDark),
                  const SizedBox(height: 16),

                  // Portfolios / Projects Tabs
                  _buildProjectsSection(dev, isDark),
                  const SizedBox(height: 16),

                  // Ratings & reviews
                  _buildRatingsSection(dev, isDark),
                  const SizedBox(height: 24),

                  // Settings Panel lists
                  if (isMe) _buildAccountSettingsList(context, isDark),
                  const SizedBox(height: 100), // Avoid bottom navbar
                ],
              ),
            ),
          ],
        )),
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context, DeveloperModel dev, bool isMe, bool isDark) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Cover Photo banner
        Container(
          height: 180,
          width: double.infinity,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: NetworkImage(dev.coverImage),
              fit: BoxFit.cover,
            ),
          ),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.black.withOpacity(0.4), Colors.transparent],
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
              ),
            ),
          ),
        ),
        // Navigation Buttons on top of cover
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (!isMe)
                  CircleAvatar(
                    backgroundColor: Colors.black26,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                  )
                else
                  const SizedBox(),
                if (isMe)
                  CircleAvatar(
                    backgroundColor: Colors.black26,
                    child: IconButton(
                      icon: const Icon(Icons.settings_outlined, color: Colors.white),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const SettingsScreen()),
                        );
                      },
                    ),
                  ),
              ],
            ),
          ),
        ),
        // Avatar offset overlay
        Positioned(
          bottom: -50,
          left: 20,
          child: Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: isDark ? AppColors.bgDark : AppColors.bgLight,
              shape: BoxShape.circle,
            ),
            child: CircleAvatar(
              radius: 54,
              backgroundImage: NetworkImage(dev.avatar),
            ),
          ),
        ),
        // Action Buttons overlay (Edit profile or Invite/Message)
        Positioned(
          bottom: -45,
          right: 20,
          child: isMe
              ? Row(
                  children: [
                    ElevatedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const EditProfileScreen()),
                        );
                      },
                      icon: const Icon(Icons.edit_outlined, size: 16),
                      label: const Text('Edit Profile'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      ),
                    ),
                  ],
                )
              : Row(
                  children: [
                    PremiumButton(
                      height: 40,
                      borderRadius: 16,
                      icon: Icons.chat_bubble_outline,
                      onPressed: () {
                        // Locate or initiate channel with simulated room
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const ChatRoomScreen(channelId: 'chat_1')),
                        );
                      },
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Invitation sent to ${dev.name} to join AgenticCoders!'),
                            backgroundColor: AppColors.success,
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isDark ? AppColors.cardDark : Colors.white,
                        foregroundColor: isDark ? Colors.white : Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                          side: BorderSide(color: isDark ? AppColors.borderDark : AppColors.borderLight),
                        ),
                      ),
                      child: const Text('Invite'),
                    ),
                  ],
                ),
        ),
      ],
    );
  }

  Widget _buildAboutCard(DeveloperModel dev, bool isDark) {
    return Container(
      margin: const EdgeInsets.only(top: 54),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                dev.name,
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              if (dev.isPremium) ...[
                const SizedBox(width: 6),
                const Icon(Icons.verified, color: AppColors.accent, size: 20),
              ]
            ],
          ),
          Text(
            dev.role,
            style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600, fontSize: 15),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.location_on_outlined, size: 16),
              const SizedBox(width: 4),
              Text(dev.location, style: const TextStyle(fontSize: 13)),
              const SizedBox(width: 16),
              const Icon(Icons.school_outlined, size: 16),
              const SizedBox(width: 4),
              Text(dev.college.split(" (").first, style: const TextStyle(fontSize: 13)),
            ],
          ),
          const SizedBox(height: 16),
          PremiumCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Bio', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 8),
                Text(
                  dev.bio,
                  style: TextStyle(fontSize: 13, color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight, height: 1.5),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildCountCol('Followers', '${dev.followers}'),
                    _buildCountCol('Following', '${dev.following}'),
                    _buildCountCol('Rating', '${dev.rating} ⭐'),
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildCountCol(String label, String count) {
    return Column(
      children: [
        Text(count, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 2),
        Text(label, style: const TextStyle(fontSize: 11, color: Colors.grey)),
      ],
    );
  }

  Widget _buildSocialChannels(BuildContext context, DeveloperModel dev, bool isDark) {
    return Row(
      children: [
        Expanded(
          child: _buildSocialIconCard(Icons.code_outlined, 'GitHub', dev.github, isDark),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _buildSocialIconCard(Icons.business_center_outlined, 'LinkedIn', dev.linkedin, isDark),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _buildSocialIconCard(Icons.language_outlined, 'Portfolio', dev.portfolio, isDark),
        ),
      ],
    );
  }

  Widget _buildSocialIconCard(IconData icon, String label, String link, bool isDark) {
    return PremiumCard(
      padding: const EdgeInsets.symmetric(vertical: 12),
      onTap: () {},
      child: Column(
        children: [
          Icon(icon, color: AppColors.primary, size: 20),
          const SizedBox(height: 6),
          Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildBadgesGrid(DeveloperModel dev, bool isDark) {
    return PremiumCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Earned Badges', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: dev.badges.map((badge) {
              return Tooltip(
                message: badge.description,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: badge.color.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: badge.color.withOpacity(0.3)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(badge.icon, color: badge.color, size: 16),
                      const SizedBox(width: 6),
                      Text(
                        badge.name,
                        style: TextStyle(color: badge.color, fontSize: 11, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildSkillsCard(DeveloperModel dev, bool isDark) {
    return PremiumCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Skills & Tech Stack', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          const SizedBox(height: 12),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: dev.skills.map((skill) {
              return Chip(
                label: Text(skill),
                backgroundColor: isDark ? const Color(0xFF334155) : const Color(0xFFF1F5F9),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                side: BorderSide.none,
                labelStyle: const TextStyle(fontSize: 12),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          const Text('Focus Interests', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          const SizedBox(height: 12),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: dev.interests.map((interest) {
              return Chip(
                label: Text(interest),
                backgroundColor: AppColors.accent.withOpacity(0.1),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                side: const BorderSide(color: AppColors.accent, width: 0.5),
                labelStyle: const TextStyle(fontSize: 12, color: AppColors.accent, fontWeight: FontWeight.bold),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildExperienceTimeline(DeveloperModel dev, bool isDark) {
    return PremiumCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Work Experience', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          const SizedBox(height: 16),
          ...dev.experience.map((exp) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 4),
                    width: 10,
                    height: 10,
                    decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(exp.role, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                            Text(exp.duration, style: const TextStyle(fontSize: 11, color: Colors.grey)),
                          ],
                        ),
                        Text(exp.company, style: const TextStyle(color: AppColors.primary, fontSize: 12, fontWeight: FontWeight.w600)),
                        const SizedBox(height: 6),
                        Text(
                          exp.description,
                          style: TextStyle(fontSize: 12, color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            );
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildProjectsSection(DeveloperModel dev, bool isDark) {
    return DefaultTabController(
      length: 5,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8.0),
            child: Text('Portfolio & Contributions', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ),
          TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            labelColor: AppColors.primary,
            unselectedLabelColor: Colors.grey,
            tabs: const [
              Tab(text: 'Projects'),
              Tab(text: 'Hackathons'),
              Tab(text: 'Open Source'),
              Tab(text: 'Research'),
              Tab(text: 'Freelance'),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 300,
            child: TabBarView(
              children: [
                _buildProjectsList(dev.projects, isDark),
                _buildMockContributionList('Hackathon Wins', ['TeamSync Onboarding', 'AI Co-Founder Finder'], 'Gold Medalist at SF Hackathon 2026', isDark),
                _buildMockContributionList('Open Source Pull Requests', ['flutter/flutter #10928', 'google/jax #8493'], 'Optimized rendering loop on canvas paint.', isDark),
                _buildMockContributionList('Research Papers', ['Distributed Agent Architectures', 'LLMs in Flutter State'], 'Published in IEEE SaaS Journal 2025', isDark),
                _buildMockContributionList('Freelance Contracts', ['E-Commerce SaaS Backend', 'Web3 Escrow Ledger App'], 'Completed milestone checks with 5.0 Rating', isDark),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyTeamCard(String note, bool isDark) {
    return Container(
      width: double.infinity,
      child: PremiumCard(
        color: isDark ? const Color(0xFF1E293B).withOpacity(0.4) : Colors.white,
        child: Text(
          note,
          style: TextStyle(color: isDark ? AppColors.textPlaceholderDark : AppColors.textPlaceholderLight, fontSize: 13),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  Widget _buildRatingsSection(DeveloperModel dev, bool isDark) {
    return PremiumCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Teammate Reviews', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          const SizedBox(height: 16),
          if (dev.reviews.isEmpty)
            Text(
              'No reviews received yet.',
              style: TextStyle(color: isDark ? AppColors.textPlaceholderDark : AppColors.textPlaceholderLight, fontSize: 12),
            )
          else
            ...dev.reviews.map((rev) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 14,
                          backgroundImage: NetworkImage(rev.reviewerAvatar),
                        ),
                        const SizedBox(width: 8),
                        Text(rev.reviewerName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                        const Spacer(),
                        Row(
                          children: List.generate(5, (index) {
                            return Icon(
                              Icons.star,
                              color: index < rev.rating ? Colors.amber : Colors.grey[300],
                              size: 12,
                            );
                          }),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '"${rev.comment}"',
                      style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic, color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight),
                    ),
                    const SizedBox(height: 4),
                    Text(rev.date, style: const TextStyle(fontSize: 9, color: Colors.grey)),
                    const SizedBox(height: 8),
                    Divider(color: isDark ? AppColors.borderDark : AppColors.borderLight),
                  ],
                ),
              );
            }).toList(),
        ],
      ),
    );
  }

  Widget _buildProfileStatsRow(DeveloperModel dev, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(top: 60.0, left: 20, right: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem('Projects', '${dev.projects.length}'),
          _buildStatItem('Rating', '${dev.rating}'),
          _buildStatItem('AI Score', '94'),
          _buildStatItem('Followers', '182'),
          _buildStatItem('Following', '90'),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey)),
      ],
    );
  }

  Widget _buildXPProgressCard(DeveloperModel dev, bool isDark) {
    return GlassContainer(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Rank: Level 4 Gold', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                Text('3 Day Streak 🔥', style: TextStyle(color: AppColors.warning, fontWeight: FontWeight.bold, fontSize: 11)),
              ],
            ),
            const SizedBox(height: 12),
            LinearProgressIndicator(
              value: 0.72,
              backgroundColor: isDark ? const Color(0xFF1E293B) : const Color(0xFFE2E8F0),
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
            ),
            const SizedBox(height: 8),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('720 / 1000 XP to next tier', style: TextStyle(fontSize: 10, color: Colors.grey)),
                Text('+280 XP needed', style: TextStyle(fontSize: 10, color: AppColors.accent, fontWeight: FontWeight.bold)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProjectsList(List<ProjectModel> projects, bool isDark) {
    if (projects.isEmpty) {
      return _buildEmptyTeamCard('No projects listed yet.', isDark);
    }
    return ListView.builder(
      itemCount: projects.length,
      itemBuilder: (context, index) {
        final proj = projects[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(proj.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                    if (proj.link != null) const Icon(Icons.launch, size: 14, color: AppColors.primary),
                  ],
                ),
                const SizedBox(height: 4),
                Text('Role: ${proj.role}', style: const TextStyle(fontSize: 11, color: AppColors.primary, fontWeight: FontWeight.w600)),
                const SizedBox(height: 6),
                Text(proj.description, style: const TextStyle(fontSize: 11.5, color: Colors.grey), maxLines: 2, overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildMockContributionList(String header, List<String> items, String subText, bool isDark) {
    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            leading: const Icon(Icons.stars, color: AppColors.accent, size: 20),
            title: Text(items[index], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
            subtitle: Text(subText, style: const TextStyle(fontSize: 11)),
          ),
        );
      },
    );
  }

  Widget _buildAccountSettingsList(BuildContext context, bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 8.0),
          child: Text('Account & Settings', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        ),
        ListTile(
          leading: const Icon(Icons.supervised_user_circle_outlined, color: AppColors.primary),
          title: const Text('Switch User Role Dashboard', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
          trailing: const Icon(Icons.arrow_forward_ios, size: 14),
          onTap: () {
            _showRoleSwitcherDialog(context, isDark);
          },
        ),
        const Divider(),
        ListTile(
          leading: const Icon(Icons.file_present_outlined, color: AppColors.primary),
          title: const Text('View Synchronized Resume PDF', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
          trailing: const Icon(Icons.arrow_forward_ios, size: 14),
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Displaying Prateek_Resume.pdf...')));
          },
        ),
        const Divider(),
        ListTile(
          leading: const Icon(Icons.workspace_premium_outlined, color: AppColors.warning),
          title: const Text('Sync Premium Tier Dashboard', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
          trailing: const Icon(Icons.arrow_forward_ios, size: 14),
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => const SettingsScreen()));
          },
        ),
        const Divider(),
        ListTile(
          leading: const Icon(Icons.help_outline, color: Colors.grey),
          title: const Text('Help Center & FAQs', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
          trailing: const Icon(Icons.arrow_forward_ios, size: 14),
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => const SettingsScreen()));
          },
        ),
        const Divider(),
        ListTile(
          leading: const Icon(Icons.logout, color: AppColors.error),
          title: const Text('Sign Out', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
          onTap: () {
            Navigator.pop(context);
          },
        ),
      ],
    );
  }

  void _showRoleSwitcherDialog(BuildContext context, bool isDark) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          title: const Text('Select Role Panel', style: TextStyle(fontWeight: FontWeight.bold)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildRoleTile(context, 'User Dashboard (Default)', Icons.person, () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Switched to User Mode. View Home feed.')));
              }),
              _buildRoleTile(context, 'Team Leader Space', Icons.stars, () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Switched to Team Leader Workspace. Try opening Teams and Project screens.')));
              }),
              _buildRoleTile(context, 'Organization Panel', Icons.business, () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (context) => const OrgDashboard()));
              }),
              _buildRoleTile(context, 'Platform Admin Control', Icons.admin_panel_settings, () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (context) => const AdminDashboard()));
              }),
            ],
          ),
        );
      },
    );
  }

  Widget _buildRoleTile(BuildContext context, String label, IconData icon, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primary),
      title: Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
      onTap: onTap,
    );
  }
}
