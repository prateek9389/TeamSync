import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/premium_card.dart';
import '../../../../core/providers/app_state_provider.dart';
import '../../../../core/constants/dummy_data.dart';
import '../../../../core/utils/app_responsive.dart';
import '../../../profile/presentation/screens/profile_screen.dart';
import '../../../team_details/presentation/screens/team_details_screen.dart';

class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({Key? key}) : super(key: key);

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> with SingleTickerProviderStateMixin {
  bool _isGridView = false;
  final TextEditingController _searchController = TextEditingController();
  late TabController _searchTabController;
  String _selectedSubCategory = 'All';
  final List<String> _subCategories = [
    'All', 'Developers', 'Designers', 'AI Engineers', 'Flutter Developers',
    'React Developers', 'Backend Developers', 'Startup Founders', 'Mentors', 'Investors'
  ];

  @override
  void initState() {
    super.initState();
    _searchTabController = TabController(length: 7, vsync: this);
    _searchTabController.addListener(() {
      if (!_searchTabController.indexIsChanging) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchTabController.dispose();
    super.dispose();
  }

  void _showFilterSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return const FilterBottomSheet();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final state = Provider.of<AppStateProvider>(context);
    final r = AppResponsive.of(context);

    // Apply filtering on Developers list
    final filteredDevs = state.developers.where((dev) {
      // Search text match
      final matchesSearch = dev.name.toLowerCase().contains(state.searchQuery.toLowerCase()) ||
          dev.role.toLowerCase().contains(state.searchQuery.toLowerCase()) ||
          dev.skills.any((s) => s.toLowerCase().contains(state.searchQuery.toLowerCase()));

      // Project Type / Interest Match
      final matchesInterest = state.selectedProjectType == 'All' ||
          dev.interests.contains(state.selectedProjectType);

      // Availability Match
      final matchesAvailability = state.selectedAvailability == 'All' ||
          dev.availability == state.selectedAvailability;

      // Experience Level Match (Junior < 3, Mid 3-5, Senior > 5)
      bool matchesExperience = true;
      if (state.selectedExperience != 'All') {
        if (state.selectedExperience == 'Junior') {
          matchesExperience = dev.experienceYears < 3;
        } else if (state.selectedExperience == 'Mid') {
          matchesExperience = dev.experienceYears >= 3 && dev.experienceYears <= 5;
        } else if (state.selectedExperience == 'Senior') {
          matchesExperience = dev.experienceYears > 5;
        }
      }

      // Skills selection match
      final matchesSkills = state.selectedSkills.isEmpty ||
          state.selectedSkills.every((s) => dev.skills.contains(s));

      return matchesSearch && matchesInterest && matchesAvailability && matchesExperience && matchesSkills;
    }).toList();

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Search Bar & Filter Button Header
            Padding(
              padding: EdgeInsets.all(r.horizontalPadding),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.02),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          )
                        ],
                      ),
                      child: TextField(
                        controller: _searchController,
                        onChanged: (val) {
                          state.updateSearchQuery(val);
                        },
                        style: TextStyle(
                          color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                        ),
                        decoration: InputDecoration(
                          hintText: 'Search skills, developers, roles...',
                          hintStyle: TextStyle(
                            color: isDark ? AppColors.textPlaceholderDark : AppColors.textPlaceholderLight,
                          ),
                          prefixIcon: const Icon(Icons.search),
                          filled: true,
                          fillColor: isDark ? AppColors.cardDark : Colors.white,
                          contentPadding: const EdgeInsets.symmetric(vertical: 14),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide(
                              color: isDark ? AppColors.borderDark : AppColors.borderLight,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide(
                              color: isDark ? AppColors.borderDark : AppColors.borderLight,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide(
                              color: isDark ? AppColors.accent : AppColors.primary,
                              width: 1.5,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Filter Toggle Button
                  InkWell(
                    onTap: () => _showFilterSheet(context),
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      height: 52,
                      width: 52,
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.cardDark : Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isDark ? AppColors.borderDark : AppColors.borderLight,
                        ),
                      ),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Icon(
                            Icons.tune_outlined,
                            color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                          ),
                          // Badge if filters active
                          if (state.selectedProjectType != 'All' ||
                              state.selectedAvailability != 'All' ||
                              state.selectedExperience != 'All' ||
                              state.selectedSkills.isNotEmpty)
                            Positioned(
                              top: 10,
                              right: 10,
                              child: Container(
                                width: 8,
                                height: 8,
                                decoration: const BoxDecoration(
                                  color: AppColors.accent,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Search segments TabBar
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
              decoration: BoxDecoration(
                color: isDark ? AppColors.cardDark : Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: isDark ? AppColors.borderDark : AppColors.borderLight),
              ),
              child: TabBar(
                controller: _searchTabController,
                indicatorSize: TabBarIndicatorSize.tab,
                dividerColor: Colors.transparent,
                indicator: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(14),
                ),
                labelColor: Colors.white,
                unselectedLabelColor: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                tabs: const [
                  Tab(text: 'Talents'),
                  Tab(text: 'Teams'),
                  Tab(text: 'Projects'),
                  Tab(text: 'Events'),
                  Tab(text: 'Orgs'),
                  Tab(text: 'Mentors'),
                  Tab(text: 'Investors'),
                ],
              ),
            ),
            
            Expanded(
              child: _buildSelectedTabContent(context, state, isDark),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(bool isDark) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.search_off_outlined, size: 64, color: AppColors.error),
          const SizedBox(height: 16),
          Text(
            'No Talents Found',
            style: AppTypography.h3(isDark: isDark).copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Try adjusting filters or checking spelling.',
            style: AppTypography.bodySmall(isDark: isDark),
          ),
        ],
      ),
    );
  }

  Widget _buildListDeveloperCard(BuildContext context, DeveloperModel dev, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: PremiumCard(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => ProfileScreen(developerId: dev.id)),
          );
        },
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 28,
              backgroundImage: NetworkImage(dev.avatar),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        dev.name,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                        ),
                      ),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                            margin: const EdgeInsets.only(right: 8),
                            decoration: BoxDecoration(
                              color: AppColors.accent.withOpacity(0.12),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const Text(
                              '94% AI Match',
                              style: TextStyle(color: AppColors.accent, fontSize: 9, fontWeight: FontWeight.bold),
                            ),
                          ),
                          const Icon(Icons.star, color: Colors.amber, size: 16),
                          const SizedBox(width: 4),
                          Text(
                            '${dev.rating}',
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Text(
                    dev.role,
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    dev.bio,
                    style: TextStyle(
                      fontSize: 12,
                      color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 12),
                  // Skills Chips
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: dev.skills.take(3).map((skill) {
                      return Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: isDark ? const Color(0xFF334155) : const Color(0xFFF1F5F9),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          skill,
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                            color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 12),
                  Divider(color: isDark ? AppColors.borderDark : AppColors.borderLight),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.location_on_outlined, size: 14),
                          const SizedBox(width: 4),
                          Text(
                            dev.location.split(',').last.trim(),
                            style: const TextStyle(fontSize: 11),
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: dev.availability == 'Full-Time'
                              ? AppColors.success.withOpacity(0.12)
                              : AppColors.warning.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          dev.availability,
                          style: TextStyle(
                            color: dev.availability == 'Full-Time'
                                ? AppColors.success
                                : AppColors.warning,
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                          ),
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

  Widget _buildGridDeveloperCard(BuildContext context, DeveloperModel dev, bool isDark) {
    return PremiumCard(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ProfileScreen(developerId: dev.id)),
        );
      },
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 28,
            backgroundImage: NetworkImage(dev.avatar),
          ),
          const SizedBox(height: 8),
          Text(
            dev.name,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
          ),
          Text(
            dev.role,
            style: const TextStyle(
              color: AppColors.primary,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.star, color: Colors.amber, size: 14),
              const SizedBox(width: 2),
              Text(
                '${dev.rating}',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
            decoration: BoxDecoration(
              color: AppColors.accent.withOpacity(0.12),
              borderRadius: BorderRadius.circular(6),
            ),
            child: const Text(
              '94% AI Match',
              style: TextStyle(color: AppColors.accent, fontSize: 8, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: Wrap(
              spacing: 4,
              runSpacing: 4,
              alignment: WrapAlignment.center,
              children: dev.skills.take(2).map((skill) {
                return Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF334155) : const Color(0xFFF1F5F9),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    skill,
                    style: TextStyle(
                      fontSize: 9,
                      color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: dev.availability == 'Full-Time'
                  ? AppColors.success.withOpacity(0.12)
                  : AppColors.warning.withOpacity(0.12),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              dev.availability,
              style: TextStyle(
                color: dev.availability == 'Full-Time'
                    ? AppColors.success
                    : AppColors.warning,
                fontSize: 9,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSelectedTabContent(BuildContext context, AppStateProvider state, bool isDark) {
    final query = state.searchQuery.toLowerCase();
    final r = AppResponsive.of(context);
    
    switch (_searchTabController.index) {
      case 0:
        // Talents
        final filteredDevs = state.developers.where((dev) {
          final matchesSearch = dev.name.toLowerCase().contains(query) ||
              dev.role.toLowerCase().contains(query) ||
              dev.skills.any((s) => s.toLowerCase().contains(query));
          final matchesInterest = state.selectedProjectType == 'All' || dev.interests.contains(state.selectedProjectType);
          final matchesAvailability = state.selectedAvailability == 'All' || dev.availability == state.selectedAvailability;
          bool matchesExperience = true;
          if (state.selectedExperience != 'All') {
            if (state.selectedExperience == 'Junior') {
              matchesExperience = dev.experienceYears < 3;
            } else if (state.selectedExperience == 'Mid') {
              matchesExperience = dev.experienceYears >= 3 && dev.experienceYears <= 5;
            } else if (state.selectedExperience == 'Senior') {
              matchesExperience = dev.experienceYears > 5;
            }
          }
          final matchesSkills = state.selectedSkills.isEmpty || state.selectedSkills.every((s) => dev.skills.contains(s));

          // Category/Role Filter
          bool matchesCategory = true;
          if (_selectedSubCategory != 'All') {
            if (_selectedSubCategory == 'Developers') {
              matchesCategory = dev.role.toLowerCase().contains('developer') || dev.role.toLowerCase().contains('engineer');
            } else if (_selectedSubCategory == 'Designers') {
              matchesCategory = dev.role.toLowerCase().contains('designer') || dev.role.toLowerCase().contains('ui') || dev.role.toLowerCase().contains('ux');
            } else if (_selectedSubCategory == 'AI Engineers') {
              matchesCategory = dev.role.toLowerCase().contains('ai') || dev.role.toLowerCase().contains('ml') || dev.role.toLowerCase().contains('data') || dev.role.toLowerCase().contains('intelligence');
            } else if (_selectedSubCategory == 'Flutter Developers') {
              matchesCategory = dev.role.toLowerCase().contains('flutter');
            } else if (_selectedSubCategory == 'React Developers') {
              matchesCategory = dev.role.toLowerCase().contains('react');
            } else if (_selectedSubCategory == 'Backend Developers') {
              matchesCategory = dev.role.toLowerCase().contains('backend');
            } else if (_selectedSubCategory == 'Startup Founders') {
              matchesCategory = dev.role.toLowerCase().contains('founder') || dev.role.toLowerCase().contains('co-founder');
            } else if (_selectedSubCategory == 'Mentors') {
              matchesCategory = dev.role.toLowerCase().contains('mentor');
            } else if (_selectedSubCategory == 'Investors') {
              matchesCategory = dev.role.toLowerCase().contains('investor') || dev.role.toLowerCase().contains('vc');
            }
          }

          return matchesSearch && matchesInterest && matchesAvailability && matchesExperience && matchesSkills && matchesCategory;
        }).toList();

        return Column(
          children: [
            SizedBox(
              height: 48,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                itemCount: _subCategories.length,
                itemBuilder: (context, index) {
                  final cat = _subCategories[index];
                  final isSelected = _selectedSubCategory == cat;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                    child: ChoiceChip(
                      label: Text(cat, style: const TextStyle(fontSize: 11)),
                      selected: isSelected,
                      selectedColor: AppColors.primary,
                      labelStyle: TextStyle(color: isSelected ? Colors.white : (isDark ? Colors.white : Colors.black)),
                      onSelected: (selected) {
                        if (selected) {
                          setState(() {
                            _selectedSubCategory = cat;
                          });
                        }
                      },
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${filteredDevs.length} Developers Found',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      _isGridView ? Icons.view_list_outlined : Icons.grid_view_outlined,
                      color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                    ),
                    onPressed: () {
                      setState(() {
                        _isGridView = !_isGridView;
                      });
                    },
                  ),
                ],
              ),
            ),
            Expanded(
              child: filteredDevs.isEmpty
                  ? _buildEmptyState(isDark)
                  : _isGridView
                      ? GridView.builder(
                          padding: EdgeInsets.only(left: r.horizontalPadding, right: r.horizontalPadding, bottom: 100),
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: r.isDesktop ? 4 : (r.isTablet ? 3 : 2),
                            childAspectRatio: 0.72,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                          ),
                          itemCount: filteredDevs.length,
                          itemBuilder: (context, index) => _buildGridDeveloperCard(context, filteredDevs[index], isDark),
                        )
                      : ListView.builder(
                          padding: EdgeInsets.only(left: r.horizontalPadding, right: r.horizontalPadding, bottom: 100),
                          itemCount: filteredDevs.length,
                          itemBuilder: (context, index) => _buildListDeveloperCard(context, filteredDevs[index], isDark),
                        ),
            ),
          ],
        );
      case 1:
        // Teams
        final filteredTeams = state.teams.where((team) {
          return team.name.toLowerCase().contains(query) || team.description.toLowerCase().contains(query);
        }).toList();
        return ListView.builder(
          padding: const EdgeInsets.only(left: 20, right: 20, bottom: 100),
          itemCount: filteredTeams.length,
          itemBuilder: (context, index) {
            final team = filteredTeams[index];
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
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
                      radius: 20,
                      backgroundImage: NetworkImage(team.logo),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(team.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                          Text(team.projectType, style: const TextStyle(color: AppColors.primary, fontSize: 11, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                    const Icon(Icons.arrow_forward_ios, size: 14),
                  ],
                ),
              ),
            );
          },
        );
      case 2:
        // Projects
        final List<Map<String, dynamic>> mockProjects = [
          {'title': 'Apex Ledger Hub', 'lead': 'Emily Watson', 'field': 'Fintech B2B', 'desc': 'Cross-border payroll compliance tool for remote contracts.'},
          {'title': 'FastDeploy CLI', 'lead': 'Alex Rivera', 'field': 'Cloud SaaS', 'desc': 'One-click serverless deployment utility engines.'}
        ];
        final filteredProjects = mockProjects.where((p) {
          return (p['title'] as String).toLowerCase().contains(query) || (p['desc'] as String).toLowerCase().contains(query);
        }).toList();
        return ListView.builder(
          padding: const EdgeInsets.only(left: 20, right: 20, bottom: 100),
          itemCount: filteredProjects.length,
          itemBuilder: (context, index) {
            final p = filteredProjects[index];
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              child: PremiumCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(p['title'] as String, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(color: AppColors.accent.withOpacity(0.12), borderRadius: BorderRadius.circular(8)),
                          child: Text(p['field'] as String, style: const TextStyle(color: AppColors.accent, fontSize: 9, fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text('Lead: ${p['lead']}', style: const TextStyle(fontSize: 11.5, color: Colors.grey)),
                    const SizedBox(height: 8),
                    Text(p['desc'] as String, style: TextStyle(fontSize: 12, color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight)),
                  ],
                ),
              ),
            );
          },
        );
      case 3:
        // Hackathons / Events
        final filteredEvents = state.hackathons.where((event) {
          return event.title.toLowerCase().contains(query) || event.organizer.toLowerCase().contains(query);
        }).toList();
        return ListView.builder(
          padding: const EdgeInsets.only(left: 20, right: 20, bottom: 100),
          itemCount: filteredEvents.length,
          itemBuilder: (context, index) {
            final event = filteredEvents[index];
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              child: PremiumCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            event.title,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Text(
                          event.prizePool,
                          style: const TextStyle(
                            color: AppColors.success,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      event.organizer,
                      style: TextStyle(
                        fontSize: 11.5,
                        color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      case 4:
        // Organizations
        final List<Map<String, String>> mockOrgs = [
          {'name': 'Stanford AI Research Lab', 'location': 'Palo Alto, CA', 'desc': 'Pushing boundaries in deep agentic frameworks.', 'logo': 'https://images.unsplash.com/photo-1559526324-4b87b5e36e44?w=100'},
          {'name': 'YCombinator W26', 'location': 'Mountain View, CA', 'desc': 'Startup accelerator funding early stage software builds.', 'logo': 'https://images.unsplash.com/photo-1614741118887-7a4ee193a5fa?w=100'}
        ];
        final filteredOrgs = mockOrgs.where((o) => o['name']!.toLowerCase().contains(query)).toList();
        return ListView.builder(
          padding: const EdgeInsets.only(left: 20, right: 20, bottom: 100),
          itemCount: filteredOrgs.length,
          itemBuilder: (context, index) {
            final org = filteredOrgs[index];
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              child: PremiumCard(
                child: Row(
                  children: [
                    CircleAvatar(radius: 20, backgroundImage: NetworkImage(org['logo']!)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(org['name']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                          Text(org['location']!, style: const TextStyle(fontSize: 10, color: Colors.grey)),
                          const SizedBox(height: 4),
                          Text(org['desc']!, style: const TextStyle(fontSize: 11.5, color: Colors.grey)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      case 5:
        // Mentors
        final List<Map<String, String>> mockMentors = [
          {'name': 'Dr. Andrew Ng', 'expertise': 'Machine Learning', 'desc': 'Professor at Stanford. Founder of DeepLearning.AI.', 'avatar': 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=100'},
          {'name': 'Jeff Dean', 'expertise': 'Distributed Systems & AI', 'desc': 'Chief Scientist at Google. Co-creator of TensorFlow.', 'avatar': 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=100'}
        ];
        final filteredMentors = mockMentors.where((m) => m['name']!.toLowerCase().contains(query)).toList();
        return ListView.builder(
          padding: const EdgeInsets.only(left: 20, right: 20, bottom: 100),
          itemCount: filteredMentors.length,
          itemBuilder: (context, index) {
            final m = filteredMentors[index];
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              child: PremiumCard(
                child: Row(
                  children: [
                    CircleAvatar(radius: 20, backgroundImage: NetworkImage(m['avatar']!)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(m['name']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.12), borderRadius: BorderRadius.circular(6)),
                                child: Text(m['expertise']!, style: const TextStyle(color: AppColors.primary, fontSize: 8, fontWeight: FontWeight.bold)),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(m['desc']!, style: const TextStyle(fontSize: 11.5, color: Colors.grey)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      case 6:
      default:
        // Investors
        final List<Map<String, String>> mockInvestors = [
          {'name': 'Neuron Ventures', 'ticket': '\$100K - \$500K', 'focus': 'Deep Tech & AI Agents', 'logo': 'https://images.unsplash.com/photo-1557683316-973673baf926?w=100'},
          {'name': 'Marc Andreessen', 'ticket': '\$500K - \$2M', 'focus': 'Software & SaaS Infrastructure', 'logo': 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=100'}
        ];
        final filteredInvestors = mockInvestors.where((inv) => inv['name']!.toLowerCase().contains(query)).toList();
        return ListView.builder(
          padding: const EdgeInsets.only(left: 20, right: 20, bottom: 100),
          itemCount: filteredInvestors.length,
          itemBuilder: (context, index) {
            final inv = filteredInvestors[index];
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              child: PremiumCard(
                child: Row(
                  children: [
                    CircleAvatar(radius: 20, backgroundImage: NetworkImage(inv['logo']!)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(inv['name']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(color: AppColors.success.withOpacity(0.12), borderRadius: BorderRadius.circular(6)),
                                child: Text(inv['ticket']!, style: const TextStyle(color: AppColors.success, fontSize: 8, fontWeight: FontWeight.bold)),
                              ),
                            ],
                          ),
                          Text('Focus: ${inv['focus']}', style: const TextStyle(fontSize: 10, color: Colors.grey)),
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
  }
}

class FilterBottomSheet extends StatefulWidget {
  const FilterBottomSheet({Key? key}) : super(key: key);

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  final List<String> _skillsOptions = ['Flutter', 'React', 'Go', 'Python', 'Figma', 'AWS', 'Solidity', 'Docker'];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final state = Provider.of<AppStateProvider>(context);

    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.bgDark : AppColors.bgLight,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(28),
          topRight: Radius.circular(28),
        ),
        border: Border.all(
          color: isDark ? AppColors.borderDark : AppColors.borderLight,
        ),
      ),
      padding: const EdgeInsets.all(24),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Filters',
                  style: AppTypography.h2(isDark: isDark),
                ),
                TextButton(
                  onPressed: () {
                    state.clearFilters();
                    Navigator.pop(context);
                  },
                  child: const Text('Clear All', style: TextStyle(color: AppColors.error)),
                ),
              ],
            ),
            const SizedBox(height: 20),
            // Project Type Filter
            const Text('Project Type', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Row(
              children: ['All', 'Hackathon', 'Startup', 'Research', 'Freelance'].map((type) {
                final isSel = state.selectedProjectType == type;
                return Padding(
                  padding: const EdgeInsets.only(right: 6.0),
                  child: ChoiceChip(
                    label: Text(type),
                    selected: isSel,
                    onSelected: (_) => state.setFilterProjectType(type),
                    selectedColor: AppColors.primary.withOpacity(0.2),
                    checkmarkColor: AppColors.primary,
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
            // Experience level Filter
            const Text('Experience Level', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Row(
              children: ['All', 'Junior', 'Mid', 'Senior'].map((exp) {
                final isSel = state.selectedExperience == exp;
                return Padding(
                  padding: const EdgeInsets.only(right: 6.0),
                  child: ChoiceChip(
                    label: Text(exp),
                    selected: isSel,
                    onSelected: (_) => state.setFilterExperience(exp),
                    selectedColor: AppColors.primary.withOpacity(0.2),
                    checkmarkColor: AppColors.primary,
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
            // Availability Filter
            const Text('Availability', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Row(
              children: ['All', 'Full-Time', 'Part-Time', 'Weekends Only'].map((avail) {
                final isSel = state.selectedAvailability == avail;
                return Padding(
                  padding: const EdgeInsets.only(right: 6.0),
                  child: ChoiceChip(
                    label: Text(avail),
                    selected: isSel,
                    onSelected: (_) => state.setFilterAvailability(avail),
                    selectedColor: AppColors.primary.withOpacity(0.2),
                    checkmarkColor: AppColors.primary,
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
            // Skills filter
            const Text('Skills Needed', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: _skillsOptions.map((skill) {
                final isSel = state.selectedSkills.contains(skill);
                return FilterChip(
                  label: Text(skill),
                  selected: isSel,
                  onSelected: (_) => state.toggleFilterSkill(skill),
                  selectedColor: AppColors.primary.withOpacity(0.2),
                  checkmarkColor: AppColors.primary,
                );
              }).toList(),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text('Apply Filters', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}
