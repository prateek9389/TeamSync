import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/premium_card.dart';
import '../../../../core/widgets/premium_button.dart';
import '../../../../core/providers/theme_provider.dart';
import '../../../admin/presentation/screens/admin_dashboard.dart';
import '../../../organization/presentation/screens/org_dashboard.dart';
import '../../../premium/presentation/screens/premium_subscription_screen.dart';
import '../../../../core/utils/app_responsive.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  void _showLinkedAccountsDialog(BuildContext context, bool isDark) {
    showDialog(
      context: context,
      builder: (context) {
        bool gitHubConnected = true;
        bool linkedInConnected = false;
        return StatefulBuilder(
          builder: (context, setModalState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
              backgroundColor: isDark ? AppColors.bgDark : AppColors.bgLight,
              title: const Text('Linked Accounts', style: TextStyle(fontWeight: FontWeight.bold)),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SwitchListTile(
                    title: const Text('GitHub Account', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                    subtitle: const Text('Sync projects and repositories', style: TextStyle(fontSize: 11)),
                    value: gitHubConnected,
                    activeColor: AppColors.accent,
                    onChanged: (val) {
                      setModalState(() {
                        gitHubConnected = val;
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(val ? 'GitHub Account Linked!' : 'GitHub Account Unlinked!')),
                      );
                    },
                  ),
                  const Divider(),
                  SwitchListTile(
                    title: const Text('LinkedIn Account', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                    subtitle: const Text('Sync education and experience', style: TextStyle(fontSize: 11)),
                    value: linkedInConnected,
                    activeColor: AppColors.accent,
                    onChanged: (val) {
                      setModalState(() {
                        linkedInConnected = val;
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(val ? 'LinkedIn Account Linked!' : 'LinkedIn Account Unlinked!')),
                      );
                    },
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Close'),
                )
              ],
            );
          }
        );
      }
    );
  }

  void _showHelpCenterSheet(BuildContext context, bool isDark) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.75,
          decoration: BoxDecoration(
            color: isDark ? AppColors.bgDark : AppColors.bgLight,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(28),
              topRight: Radius.circular(28),
            ),
          ),
          padding: const EdgeInsets.all(24),
          child: DefaultTabController(
            length: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Help Center',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                TabBar(
                  dividerColor: Colors.transparent,
                  indicatorColor: AppColors.primary,
                  labelColor: AppColors.primary,
                  unselectedLabelColor: Colors.grey,
                  tabs: const [
                    Tab(text: 'FAQs'),
                    Tab(text: 'Report Bug'),
                    Tab(text: 'Request Feature'),
                  ],
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: TabBarView(
                    children: [
                      // FAQ
                      ListView(
                        children: const [
                          ListTile(
                            title: Text('How do I join a team?', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
                            subtitle: Text('Navigate to the Discover or Teams tab, select a team, and click the "Join Team" button.', style: TextStyle(fontSize: 12)),
                          ),
                          Divider(),
                          ListTile(
                            title: Text('Is TeamSync free to use?', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
                            subtitle: Text('Yes! You can search and message teammates for free. Upgrades are available for advanced VC pitches and unlimited matches.', style: TextStyle(fontSize: 12)),
                          ),
                          Divider(),
                          ListTile(
                            title: Text('How does AI team matching work?', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
                            subtitle: Text('Our algorithms match your skills, bio, availability, and interests to outstanding projects automatically.', style: TextStyle(fontSize: 12)),
                          ),
                        ],
                      ),
                      // Report Bug
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const TextField(
                            maxLines: 4,
                            decoration: InputDecoration(
                              hintText: 'Describe the bug you encountered...',
                              border: OutlineInputBorder(),
                            ),
                          ),
                          const SizedBox(height: 12),
                          ElevatedButton.icon(
                            onPressed: () {},
                            icon: const Icon(Icons.file_upload),
                            label: const Text('Upload Screenshot (optional)'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              shadowColor: Colors.transparent,
                              foregroundColor: AppColors.primary,
                            ),
                          ),
                          const Spacer(),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context);
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Bug report submitted successfully!'), backgroundColor: AppColors.success),
                              );
                            },
                            style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, foregroundColor: Colors.white),
                            child: const Text('Submit Report'),
                          ),
                        ],
                      ),
                      // Request Feature
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const TextField(
                            maxLines: 4,
                            decoration: InputDecoration(
                              hintText: 'What feature would you like to see in TeamSync?',
                              border: OutlineInputBorder(),
                            ),
                          ),
                          const Spacer(),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context);
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Feature request submitted successfully!'), backgroundColor: AppColors.success),
                              );
                            },
                            style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, foregroundColor: Colors.white),
                            child: const Text('Submit Request'),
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
      },
    );
  }

  void _showDeleteDialog(BuildContext context, bool isDark) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          backgroundColor: isDark ? AppColors.bgDark : AppColors.bgLight,
          title: const Text('Delete Account', style: TextStyle(color: AppColors.error, fontWeight: FontWeight.bold)),
          content: const Text('Are you sure you want to permanently delete your TeamSync account? This action is irreversible.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Simulated account deletion...'), backgroundColor: AppColors.error),
                );
              },
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.error, foregroundColor: Colors.white),
              child: const Text('Delete Permanently'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final themeProvider = Provider.of<ThemeProvider>(context);
    final r = AppResponsive.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: SingleChildScrollView(
        padding: r.screenPadding,
        child: r.constrained(Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Preference list
            _buildSectionHeader('PREFERENCES', isDark),
            PremiumCard(
              child: Column(
                children: [
                  _buildSettingRow(
                    icon: Icons.dark_mode_outlined,
                    title: 'Dark Theme',
                    trailing: Switch(
                      value: themeProvider.isDarkMode,
                      onChanged: (val) {
                        themeProvider.toggleTheme();
                      },
                      activeColor: AppColors.accent,
                    ),
                  ),
                  _buildSettingRow(
                    icon: Icons.language_outlined,
                    title: 'Language',
                    trailing: const Text('English (US)', style: TextStyle(fontSize: 13, color: Colors.grey)),
                    onTap: () {},
                  ),
                  const Divider(),
                  _buildSettingRow(
                    icon: Icons.stars_outlined,
                    title: 'Premium Plan Upgrade',
                    trailing: const Icon(Icons.arrow_forward_ios, size: 14),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const PremiumSubscriptionScreen()),
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Portals for dashboards
            _buildSectionHeader('WORKSPACES', isDark),
            PremiumCard(
              child: Column(
                children: [
                  _buildSettingRow(
                    icon: Icons.corporate_fare_outlined,
                    title: 'Organization Portal',
                    trailing: const Icon(Icons.arrow_forward_ios, size: 14),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const OrgDashboard()),
                      );
                    },
                  ),
                  const Divider(),
                  _buildSettingRow(
                    icon: Icons.admin_panel_settings_outlined,
                    title: 'Admin Platform Control',
                    trailing: const Icon(Icons.arrow_forward_ios, size: 14),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const AdminDashboard()),
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Security preferences
            _buildSectionHeader('SECURITY & SYSTEM', isDark),
            PremiumCard(
              child: Column(
                children: [
                  _buildSettingRow(
                    icon: Icons.lock_outline,
                    title: 'Privacy Center',
                    trailing: const Icon(Icons.arrow_forward_ios, size: 14),
                    onTap: () {},
                  ),
                  _buildSettingRow(
                    icon: Icons.security_outlined,
                    title: 'Two-Factor Auth (2FA)',
                    trailing: const Text('Disabled', style: TextStyle(fontSize: 13, color: Colors.grey)),
                    onTap: () {},
                  ),
                  const Divider(),
                  _buildSettingRow(
                    icon: Icons.link_outlined,
                    title: 'Linked Accounts',
                    trailing: const Icon(Icons.arrow_forward_ios, size: 14),
                    onTap: () => _showLinkedAccountsDialog(context, isDark),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Legal preferences
            _buildSectionHeader('LEGAL & HELP', isDark),
            PremiumCard(
              child: Column(
                children: [
                  _buildSettingRow(
                    icon: Icons.help_outline,
                    title: 'Help Center & FAQ',
                    trailing: const Icon(Icons.arrow_forward_ios, size: 14),
                    onTap: () => _showHelpCenterSheet(context, isDark),
                  ),
                  const Divider(),
                  _buildSettingRow(
                    icon: Icons.description_outlined,
                    title: 'Terms of Service',
                    trailing: const Icon(Icons.arrow_forward_ios, size: 14),
                    onTap: () {},
                  ),
                  const Divider(),
                  _buildSettingRow(
                    icon: Icons.privacy_tip_outlined,
                    title: 'Privacy Policy',
                    trailing: const Icon(Icons.arrow_forward_ios, size: 14),
                    onTap: () {},
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // Logout & Delete CTAs
            PremiumButton(
              text: 'Sign Out',
              isSecondary: true,
              onPressed: () {
                // Return to login screen
                Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false);
              },
            ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: () => _showDeleteDialog(context, isDark),
              child: const Text(
                'Delete Account Permanently',
                style: TextStyle(color: AppColors.error, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 40),
          ],
        )),
      ),
    );
  }

  Widget _buildSectionHeader(String title, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(left: 12, bottom: 8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          color: isDark ? AppColors.textPlaceholderDark : AppColors.textPlaceholderLight,
          letterSpacing: 1.5,
        ),
      ),
    );
  }

  Widget _buildSettingRow({
    required IconData icon,
    required String title,
    required Widget trailing,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
        child: Row(
          children: [
            Icon(icon, color: AppColors.primary, size: 22),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
              ),
            ),
            trailing,
          ],
        ),
      ),
    );
  }
}
