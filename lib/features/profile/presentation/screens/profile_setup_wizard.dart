import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../core/widgets/premium_button.dart';
import '../../../../core/widgets/glass_container.dart';
import '../../../../core/widgets/premium_card.dart';
import '../../../../core/providers/app_state_provider.dart';
import '../../../main_navigation/screens/main_navigation_wrapper.dart';

class ProfileSetupWizardScreen extends StatefulWidget {
  final List<String>? initialInterests;
  final List<String>? initialSkills;

  const ProfileSetupWizardScreen({
    Key? key,
    this.initialInterests,
    this.initialSkills,
  }) : super(key: key);

  @override
  State<ProfileSetupWizardScreen> createState() => _ProfileSetupWizardScreenState();
}

class _ProfileSetupWizardScreenState extends State<ProfileSetupWizardScreen> {
  int _currentStep = 0;
  final int _totalSteps = 16;
  final PageController _pageController = PageController();

  // Step 1: Profile Photo
  String _profilePhotoUrl = 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150';
  double _zoomVal = 1.0;
  double _rotateVal = 0.0;

  // Step 2: Cover Photo
  String _coverPhotoUrl = 'https://images.unsplash.com/photo-1579546929518-9e396f3cc809?w=600';
  final List<String> _suggestedCovers = [
    'https://images.unsplash.com/photo-1579546929518-9e396f3cc809?w=600',
    'https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?w=600',
    'https://images.unsplash.com/photo-1557683316-973673baf926?w=600'
  ];

  // Step 3: Personal Info
  final _firstNameController = TextEditingController(text: 'Prateek');
  final _lastNameController = TextEditingController(text: 'Sharma');
  final _usernameController = TextEditingController(text: 'prateek_dev');
  final _headlineController = TextEditingController(text: 'Flutter & AI Enthusiast');
  final _bioController = TextEditingController(text: 'Building high-performance cross-platform SaaS projects.');
  final _dobController = TextEditingController(text: '2002-04-18');
  final _phoneController = TextEditingController(text: '+1 (555) 019-2834');
  final _emailController = TextEditingController(text: 'prateek@teamsync.io');

  // Step 4: Education
  final List<Map<String, String>> _educationList = [
    {'school': 'MIT', 'degree': 'B.S.', 'branch': 'Computer Science', 'cgpa': '3.9', 'years': '2023 - 2027'}
  ];
  final _schoolController = TextEditingController();
  final _degreeController = TextEditingController();
  final _branchController = TextEditingController();
  final _cgpaController = TextEditingController();
  final _eduYearsController = TextEditingController();

  // Step 5: Experience
  final List<Map<String, dynamic>> _experienceList = [
    {'company': 'Google Summer of Code', 'role': 'Contributor', 'duration': 'Summer 2025', 'desc': 'Optimized stream renderers in Flutter web.'}
  ];
  final _expCompanyController = TextEditingController();
  final _expRoleController = TextEditingController();
  final _expDurationController = TextEditingController();
  final _expDescController = TextEditingController();

  // Step 6: Skills
  List<String> _selectedSkills = ['Flutter', 'Dart', 'Riverpod', 'Firebase'];
  double _skillProficiency = 0.8; // Advanced

  // Step 7: Interests
  List<String> _selectedInterests = ['Hackathons', 'Startups', 'Open Source', 'AI'];

  // Step 8: Portfolio Projects
  final List<Map<String, String>> _portfolioProjects = [
    {'title': 'TeamSync Mobile Client', 'desc': 'Full glassmorphic networking app built with Flutter.', 'link': 'https://github.com/teamsync'}
  ];
  final _projTitleController = TextEditingController();
  final _projDescController = TextEditingController();
  final _projLinkController = TextEditingController();

  // Step 9: Resume
  String _resumeName = 'Prateek_Resume.pdf';
  bool _isUploadingResume = false;
  double _resumeUploadProgress = 1.0;

  // Step 10: GitHub Sync
  final _githubUsernameController = TextEditingController(text: 'prateek-sharma');
  bool _isGithubSynced = true;
  int _repoCount = 42;
  int _followersCount = 180;

  // Step 11: LinkedIn Sync
  final _linkedinUrlController = TextEditingController(text: 'https://linkedin.com/in/prateek-sharma');
  bool _isLinkedInSynced = true;

  // Step 12: Languages
  final List<Map<String, String>> _languagesList = [
    {'lang': 'English', 'level': 'Native'},
    {'lang': 'Hindi', 'level': 'Professional'}
  ];
  final _langController = TextEditingController();
  String _langLevel = 'Intermediate';

  // Step 13: Location
  final _cityController = TextEditingController(text: 'San Francisco');
  final _stateController = TextEditingController(text: 'CA');
  final _pincodeController = TextEditingController(text: '94107');

  // Step 14: Availability
  String _availabilityStatus = 'Available';
  double _weeklyHours = 35.0;
  bool _remoteOnly = true;

  // Step 15: Preferred Roles
  List<String> _preferredRoles = ['Flutter Developer', 'AI Engineer', 'UI/UX Designer'];
  final List<String> _skillsOptions = ['Flutter', 'React', 'Go', 'Python', 'Figma', 'AWS', 'Solidity', 'Docker'];

  @override
  void initState() {
    super.initState();
    if (widget.initialInterests != null) {
      _selectedInterests = List.from(widget.initialInterests!);
    }
    if (widget.initialSkills != null) {
      _selectedSkills = List.from(widget.initialSkills!);
    }
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _usernameController.dispose();
    _headlineController.dispose();
    _bioController.dispose();
    _dobController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _schoolController.dispose();
    _degreeController.dispose();
    _branchController.dispose();
    _cgpaController.dispose();
    _eduYearsController.dispose();
    _expCompanyController.dispose();
    _expRoleController.dispose();
    _expDurationController.dispose();
    _expDescController.dispose();
    _projTitleController.dispose();
    _projDescController.dispose();
    _projLinkController.dispose();
    _githubUsernameController.dispose();
    _linkedinUrlController.dispose();
    _langController.dispose();
    _cityController.dispose();
    _stateController.dispose();
    _pincodeController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  void _nextStep() {
    if (_currentStep < _totalSteps - 1) {
      setState(() {
        _currentStep++;
      });
      _pageController.animateToPage(
        _currentStep,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _prevStep() {
    if (_currentStep > 0) {
      setState(() {
        _currentStep--;
      });
      _pageController.animateToPage(
        _currentStep,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _saveDraft() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profile draft saved successfully!'), backgroundColor: AppColors.success),
    );
  }

  void _publishProfile() {
    // Save details to provider
    final state = Provider.of<AppStateProvider>(context, listen: false);
    state.updateProfile(
      name: '${_firstNameController.text} ${_lastNameController.text}',
      role: _headlineController.text,
      bio: _bioController.text,
      location: '${_cityController.text}, ${_stateController.text}',
      skills: _selectedSkills,
      interests: _selectedInterests,
      github: _githubUsernameController.text,
      linkedin: _linkedinUrlController.text,
      portfolio: 'https://teamsync.io/portfolio/prateek',
      availability: _availabilityStatus,
    );

    // Show success dialog
    final isDark = Theme.of(context).brightness == Brightness.dark;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          backgroundColor: isDark ? AppColors.bgDark : AppColors.bgLight,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          title: const Center(
            child: Icon(Icons.stars_rounded, color: AppColors.accent, size: 54),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Profile Synced!',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              Text(
                'Congratulations! Your professional portfolio is now live. Welcome to TeamSync.',
                style: TextStyle(fontSize: 13, color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight),
                textAlign: TextAlign.center,
              ),
            ],
          ),
          actions: [
            Center(
              child: SizedBox(
                width: 180,
                child: PremiumButton(
                  text: 'Enter Dashboard',
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => MainNavigationWrapper()),
                      (route) => false,
                    );
                  },
                ),
              ),
            )
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final progress = (_currentStep + 1) / _totalSteps;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Setup Your Profile'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(6),
          child: Column(
            children: [
              LinearProgressIndicator(
                value: progress,
                backgroundColor: isDark ? const Color(0xFF1E293B) : const Color(0xFFE2E8F0),
                valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Step ${_currentStep + 1} of $_totalSteps',
                      style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey),
                    ),
                    Text(
                      '${(progress * 100).toInt()}% Complete',
                      style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.primary),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: PageView(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _buildStep1ProfilePhoto(isDark),
                _buildStep2CoverPhoto(isDark),
                _buildStep3PersonalInfo(isDark),
                _buildStep4Education(isDark),
                _buildStep5Experience(isDark),
                _buildStep6Skills(isDark),
                _buildStep7Interests(isDark),
                _buildStep8Portfolio(isDark),
                _buildStep9ResumeUpload(isDark),
                _buildStep10GitHubSync(isDark),
                _buildStep11LinkedInSync(isDark),
                _buildStep12Languages(isDark),
                _buildStep13Location(isDark),
                _buildStep14Availability(isDark),
                _buildStep15PreferredRoles(isDark),
                _buildStep16ReviewAndSave(isDark),
              ],
            ),
          ),
          _buildNavigationFooter(isDark),
        ],
      ),
    );
  }

  Widget _buildNavigationFooter(bool isDark) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.bgDark : AppColors.bgLight,
        border: Border(top: BorderSide(color: isDark ? AppColors.borderDark : AppColors.borderLight)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (_currentStep > 0)
            ElevatedButton(
              onPressed: _prevStep,
              style: ElevatedButton.styleFrom(
                backgroundColor: isDark ? AppColors.cardDark : Colors.white,
                foregroundColor: isDark ? Colors.white : Colors.black,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Back'),
            )
          else
            const SizedBox(width: 80),
          TextButton(
            onPressed: _saveDraft,
            child: const Text('Save Draft', style: TextStyle(color: Colors.grey)),
          ),
          if (_currentStep < _totalSteps - 1)
            SizedBox(
              width: 110,
              child: PremiumButton(
                text: 'Continue',
                height: 40,
                borderRadius: 12,
                onPressed: _nextStep,
              ),
            )
          else
            SizedBox(
              width: 110,
              child: PremiumButton(
                text: 'Publish',
                height: 40,
                borderRadius: 12,
                onPressed: _publishProfile,
              ),
            ),
        ],
      ),
    );
  }

  // STEP 1: Upload Profile Photo
  Widget _buildStep1ProfilePhoto(bool isDark) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          const SizedBox(height: 20),
          const Text('Choose a Professional Profile Photo', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 8),
          const Text('First impressions count! Upload a clear photo of yourself.', style: TextStyle(fontSize: 12, color: Colors.grey)),
          const SizedBox(height: 32),
          // Large circular image viewport
          Transform.rotate(
            angle: _rotateVal,
            child: Transform.scale(
              scale: _zoomVal,
              child: CircleAvatar(
                radius: 80,
                backgroundImage: NetworkImage(_profilePhotoUrl),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.zoom_in),
                onPressed: () => setState(() => _zoomVal = (_zoomVal + 0.1).clamp(0.5, 2.0)),
              ),
              IconButton(
                icon: const Icon(Icons.zoom_out),
                onPressed: () => setState(() => _zoomVal = (_zoomVal - 0.1).clamp(0.5, 2.0)),
              ),
              IconButton(
                icon: const Icon(Icons.rotate_right),
                onPressed: () => setState(() => _rotateVal += 0.2),
              ),
              IconButton(
                icon: const Icon(Icons.delete_outline, color: AppColors.error),
                onPressed: () => setState(() => _profilePhotoUrl = 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150'),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: PremiumButton(
                  text: 'Camera Capture',
                  isSecondary: true,
                  onPressed: () {
                    setState(() => _profilePhotoUrl = 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150');
                  },
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: PremiumButton(
                  text: 'Upload Gallery',
                  onPressed: () {
                    setState(() => _profilePhotoUrl = 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=150');
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // STEP 2: Upload Cover Photo
  Widget _buildStep2CoverPhoto(bool isDark) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('Upload Cover Photo', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 6),
          const Text('Custom banner displays on your public developer card.', style: TextStyle(fontSize: 12, color: Colors.grey)),
          const SizedBox(height: 24),
          // Cover Preview Box
          Container(
            height: 160,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              image: DecorationImage(image: NetworkImage(_coverPhotoUrl), fit: BoxFit.cover),
            ),
          ),
          const SizedBox(height: 24),
          const Text('SUGGESTED BANNER TEMPLATES', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.2, color: Colors.grey)),
          const SizedBox(height: 12),
          Row(
            children: _suggestedCovers.map((cover) {
              return Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _coverPhotoUrl = cover),
                  child: Container(
                    height: 60,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: _coverPhotoUrl == cover ? AppColors.primary : Colors.transparent, width: 2),
                      image: DecorationImage(image: NetworkImage(cover), fit: BoxFit.cover),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 24),
          PremiumButton(
            text: 'Browse local computer templates',
            isSecondary: true,
            onPressed: () {
              setState(() => _coverPhotoUrl = 'https://images.unsplash.com/photo-1557683316-973673baf926?w=600');
            },
          ),
        ],
      ),
    );
  }

  // STEP 3: Personal Information
  Widget _buildStep3PersonalInfo(bool isDark) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('Personal Information', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 16),
          CustomTextField(controller: _firstNameController, labelText: 'First Name', prefixIcon: Icons.person),
          const SizedBox(height: 12),
          CustomTextField(controller: _lastNameController, labelText: 'Last Name', prefixIcon: Icons.person_outline),
          const SizedBox(height: 12),
          CustomTextField(controller: _usernameController, labelText: 'Username', prefixIcon: Icons.alternate_email),
          const SizedBox(height: 12),
          CustomTextField(controller: _headlineController, labelText: 'Professional Headline', prefixIcon: Icons.insights),
          const SizedBox(height: 12),
          CustomTextField(controller: _bioController, labelText: 'Bio', maxLines: 3),
        ],
      ),
    );
  }

  // STEP 4: Education
  Widget _buildStep4Education(bool isDark) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Education History', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              TextButton(
                onPressed: () {
                  if (_schoolController.text.isNotEmpty && _degreeController.text.isNotEmpty) {
                    setState(() {
                      _educationList.add({
                        'school': _schoolController.text,
                        'degree': _degreeController.text,
                        'branch': _branchController.text,
                        'cgpa': _cgpaController.text,
                        'years': _eduYearsController.text.isEmpty ? '2024 - 2028' : _eduYearsController.text,
                      });
                      _schoolController.clear();
                      _degreeController.clear();
                      _branchController.clear();
                      _cgpaController.clear();
                      _eduYearsController.clear();
                    });
                  }
                },
                child: const Text('+ Add'),
              )
            ],
          ),
          const SizedBox(height: 12),
          ..._educationList.map((edu) {
            return Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                title: Text('${edu['degree']} in ${edu['branch']}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                subtitle: Text('${edu['school']} • ${edu['years']} • GPA: ${edu['cgpa']}'),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline, color: AppColors.error, size: 18),
                  onPressed: () => setState(() => _educationList.remove(edu)),
                ),
              ),
            );
          }).toList(),
          const Divider(height: 32),
          const Text('ADD NEW EDUCATION', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey)),
          const SizedBox(height: 12),
          CustomTextField(controller: _schoolController, labelText: 'School/Institute', prefixIcon: Icons.school),
          const SizedBox(height: 12),
          CustomTextField(controller: _degreeController, labelText: 'Degree (e.g. B.Tech)', prefixIcon: Icons.book),
          const SizedBox(height: 12),
          CustomTextField(controller: _branchController, labelText: 'Branch/Major', prefixIcon: Icons.bookmark),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: CustomTextField(controller: _cgpaController, labelText: 'CGPA/GPA')),
              const SizedBox(width: 12),
              Expanded(child: CustomTextField(controller: _eduYearsController, labelText: 'Duration (Years)')),
            ],
          )
        ],
      ),
    );
  }

  // STEP 5: Experience
  Widget _buildStep5Experience(bool isDark) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Work Experience', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              TextButton(
                onPressed: () {
                  if (_expCompanyController.text.isNotEmpty && _expRoleController.text.isNotEmpty) {
                    setState(() {
                      _experienceList.add({
                        'company': _expCompanyController.text,
                        'role': _expRoleController.text,
                        'duration': _expDurationController.text.isEmpty ? 'Present' : _expDurationController.text,
                        'desc': _expDescController.text,
                      });
                      _expCompanyController.clear();
                      _expRoleController.clear();
                      _expDurationController.clear();
                      _expDescController.clear();
                    });
                  }
                },
                child: const Text('+ Add'),
              )
            ],
          ),
          const SizedBox(height: 12),
          ..._experienceList.map((exp) {
            return Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                title: Text(exp['role'] as String, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                subtitle: Text('${exp['company']} • ${exp['duration']}'),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline, color: AppColors.error, size: 18),
                  onPressed: () => setState(() => _experienceList.remove(exp)),
                ),
              ),
            );
          }).toList(),
          const Divider(height: 32),
          const Text('ADD NEW EXPERIENCE', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey)),
          const SizedBox(height: 12),
          CustomTextField(controller: _expCompanyController, labelText: 'Company Name', prefixIcon: Icons.business),
          const SizedBox(height: 12),
          CustomTextField(controller: _expRoleController, labelText: 'Your Role/Title', prefixIcon: Icons.badge),
          const SizedBox(height: 12),
          CustomTextField(controller: _expDurationController, labelText: 'Duration (e.g. 2024 - Present)', prefixIcon: Icons.calendar_today),
          const SizedBox(height: 12),
          CustomTextField(controller: _expDescController, labelText: 'Responsibilities & Achievements', maxLines: 2),
        ],
      ),
    );
  }

  // STEP 6: Skills
  Widget _buildStep6Skills(bool isDark) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('Technical Skills', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 12),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: _skillsOptions.map((skill) {
              final isSelected = _selectedSkills.contains(skill);
              return ChoiceChip(
                label: Text(skill),
                selected: isSelected,
                selectedColor: AppColors.primary,
                labelStyle: TextStyle(color: isSelected ? Colors.white : (isDark ? Colors.white : Colors.black), fontSize: 12),
                onSelected: (selected) {
                  setState(() {
                    if (selected) {
                      _selectedSkills.add(skill);
                    } else {
                      _selectedSkills.remove(skill);
                    }
                  });
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Skill Proficiency Level', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              Text(
                _skillProficiency < 0.3
                    ? 'Beginner'
                    : _skillProficiency < 0.6
                        ? 'Intermediate'
                        : _skillProficiency < 0.9
                            ? 'Advanced'
                            : 'Expert',
                style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          Slider(
            value: _skillProficiency,
            onChanged: (val) => setState(() => _skillProficiency = val),
          ),
        ],
      ),
    );
  }

  // STEP 7: Interests
  Widget _buildStep7Interests(bool isDark) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('Focus Interests', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 6),
          const Text('Choose hubs you wish to explore on TeamSync.', style: TextStyle(fontSize: 12, color: Colors.grey)),
          const SizedBox(height: 20),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: ['Hackathons', 'Startups', 'Open Source', 'Research', 'AI/ML', 'Design', 'Freelancing'].map((interest) {
              final isSelected = _selectedInterests.contains(interest);
              return ChoiceChip(
                label: Text(interest),
                selected: isSelected,
                selectedColor: AppColors.accent,
                labelStyle: TextStyle(color: isSelected ? Colors.white : (isDark ? Colors.white : Colors.black), fontSize: 12),
                onSelected: (selected) {
                  setState(() {
                    if (selected) {
                      _selectedInterests.add(interest);
                    } else {
                      _selectedInterests.remove(interest);
                    }
                  });
                },
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  // STEP 8: Portfolio
  Widget _buildStep8Portfolio(bool isDark) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Featured Projects', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              TextButton(
                onPressed: () {
                  if (_projTitleController.text.isNotEmpty) {
                    setState(() {
                      _portfolioProjects.add({
                        'title': _projTitleController.text,
                        'desc': _projDescController.text,
                        'link': _projLinkController.text,
                      });
                      _projTitleController.clear();
                      _projDescController.clear();
                      _projLinkController.clear();
                    });
                  }
                },
                child: const Text('+ Add'),
              )
            ],
          ),
          const SizedBox(height: 12),
          ..._portfolioProjects.map((p) {
            return Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                title: Text(p['title']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                subtitle: Text(p['link']!),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline, color: AppColors.error, size: 18),
                  onPressed: () => setState(() => _portfolioProjects.remove(p)),
                ),
              ),
            );
          }).toList(),
          const Divider(height: 32),
          const Text('ADD NEW PROJECT', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey)),
          const SizedBox(height: 12),
          CustomTextField(controller: _projTitleController, labelText: 'Project Title', prefixIcon: Icons.title),
          const SizedBox(height: 12),
          CustomTextField(controller: _projDescController, labelText: 'Description'),
          const SizedBox(height: 12),
          CustomTextField(controller: _projLinkController, labelText: 'GitHub / Demo Link', prefixIcon: Icons.link),
        ],
      ),
    );
  }

  // STEP 9: Resume Upload
  Widget _buildStep9ResumeUpload(bool isDark) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('Upload Your Resume', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 24),
          PremiumCard(
            child: Column(
              children: [
                const Icon(Icons.picture_as_pdf, size: 48, color: AppColors.error),
                const SizedBox(height: 16),
                Text(_resumeName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 8),
                if (_isUploadingResume)
                  LinearProgressIndicator(value: _resumeUploadProgress)
                else
                  const Text('Upload complete! Resume Strength Score: 86%', style: TextStyle(fontSize: 11, color: AppColors.success, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          const SizedBox(height: 24),
          PremiumButton(
            text: 'Upload PDF / DOCX',
            onPressed: () {
              setState(() {
                _isUploadingResume = true;
                _resumeUploadProgress = 0.0;
              });
              // mock upload tick
              Future.delayed(const Duration(milliseconds: 500), () {
                if (mounted) setState(() => _resumeUploadProgress = 0.5);
              });
              Future.delayed(const Duration(milliseconds: 1000), () {
                if (mounted) {
                  setState(() {
                    _resumeUploadProgress = 1.0;
                    _isUploadingResume = false;
                    _resumeName = 'Prateek_CS_Resume_2026.pdf';
                  });
                }
              });
            },
          ),
        ],
      ),
    );
  }

  // STEP 10: GitHub Sync
  Widget _buildStep10GitHubSync(bool isDark) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('Sync GitHub Portfolio', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 16),
          CustomTextField(
            controller: _githubUsernameController,
            labelText: 'GitHub Username',
            prefixIcon: Icons.code,
            onChanged: (val) {
              if (val.isEmpty) setState(() => _isGithubSynced = false);
            },
          ),
          const SizedBox(height: 20),
          if (_isGithubSynced)
            PremiumCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const CircleAvatar(radius: 16, backgroundImage: NetworkImage('https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=50')),
                      const SizedBox(width: 10),
                      Text(_githubUsernameController.text, style: const TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Column(children: [Text('$_repoCount', style: const TextStyle(fontWeight: FontWeight.bold)), const Text('Repos', style: TextStyle(fontSize: 10))]),
                      Column(children: [Text('$_followersCount', style: const TextStyle(fontWeight: FontWeight.bold)), const Text('Followers', style: TextStyle(fontSize: 10))]),
                    ],
                  )
                ],
              ),
            ),
          const SizedBox(height: 24),
          PremiumButton(
            text: _isGithubSynced ? 'Re-Sync Profile Metrics' : 'Connect GitHub Account',
            isSecondary: _isGithubSynced,
            onPressed: () {
              setState(() {
                _isGithubSynced = true;
                _repoCount = 48;
                _followersCount = 192;
              });
            },
          ),
        ],
      ),
    );
  }

  // STEP 11: LinkedIn Sync
  Widget _buildStep11LinkedInSync(bool isDark) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('Sync LinkedIn Credentials', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 16),
          CustomTextField(controller: _linkedinUrlController, labelText: 'LinkedIn Profile URL', prefixIcon: Icons.business),
          const SizedBox(height: 24),
          if (_isLinkedInSynced)
            PremiumCard(
              child: Row(
                children: [
                  const Icon(Icons.verified, color: AppColors.accent),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('LinkedIn Sync Verified', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                        Text('Synced: 2 work history entries, 1 university degree.', style: TextStyle(fontSize: 11, color: Colors.grey)),
                      ],
                    ),
                  )
                ],
              ),
            ),
          const SizedBox(height: 24),
          PremiumButton(
            text: 'Verify LinkedIn Connection',
            onPressed: () => setState(() => _isLinkedInSynced = true),
          ),
        ],
      ),
    );
  }

  // STEP 12: Languages
  Widget _buildStep12Languages(bool isDark) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Languages Spoken', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              TextButton(
                onPressed: () {
                  if (_langController.text.isNotEmpty) {
                    setState(() {
                      _languagesList.add({'lang': _langController.text, 'level': _langLevel});
                      _langController.clear();
                    });
                  }
                },
                child: const Text('+ Add'),
              )
            ],
          ),
          const SizedBox(height: 12),
          ..._languagesList.map((l) {
            return Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                title: Text(l['lang']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                subtitle: Text(l['level']!),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline, color: AppColors.error, size: 18),
                  onPressed: () => setState(() => _languagesList.remove(l)),
                ),
              ),
            );
          }).toList(),
          const Divider(height: 32),
          const Text('ADD NEW LANGUAGE', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey)),
          const SizedBox(height: 12),
          CustomTextField(controller: _langController, labelText: 'Language (e.g. French)', prefixIcon: Icons.translate),
          const SizedBox(height: 12),
          DropdownButton<String>(
            value: _langLevel,
            isExpanded: true,
            underline: Container(height: 1, color: Colors.grey),
            items: ['Native', 'Professional', 'Intermediate', 'Basic'].map((lvl) {
              return DropdownMenuItem<String>(value: lvl, child: Text(lvl));
            }).toList(),
            onChanged: (val) {
              if (val != null) setState(() => _langLevel = val);
            },
          )
        ],
      ),
    );
  }

  // STEP 13: Location
  Widget _buildStep13Location(bool isDark) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('Your Location', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 16),
          // Map Placeholder Visual
          Container(
            height: 150,
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: isDark ? AppColors.borderDark : AppColors.borderLight),
            ),
            child: const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.map, size: 36, color: AppColors.primary),
                  SizedBox(height: 8),
                  Text('Map Pin Placed (San Francisco, CA)', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          CustomTextField(controller: _cityController, labelText: 'City'),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: CustomTextField(controller: _stateController, labelText: 'State')),
              const SizedBox(width: 12),
              Expanded(child: CustomTextField(controller: _pincodeController, labelText: 'Zip Code/Pincode')),
            ],
          )
        ],
      ),
    );
  }

  // STEP 14: Availability
  Widget _buildStep14Availability(bool isDark) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('Your Availability', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 16),
          DropdownButton<String>(
            value: _availabilityStatus,
            isExpanded: true,
            items: ['Available', 'Busy', 'Freelancing', 'Internship', 'Startup'].map((status) {
              return DropdownMenuItem<String>(value: status, child: Text(status));
            }).toList(),
            onChanged: (val) {
              if (val != null) setState(() => _availabilityStatus = val);
            },
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Weekly Hours Available', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              Text('${_weeklyHours.toInt()} Hours', style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary)),
            ],
          ),
          Slider(
            value: _weeklyHours,
            min: 0.0,
            max: 80.0,
            onChanged: (val) => setState(() => _weeklyHours = val),
          ),
          const SizedBox(height: 16),
          SwitchListTile(
            title: const Text('Open to remote work only', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
            value: _remoteOnly,
            activeColor: AppColors.primary,
            onChanged: (val) => setState(() => _remoteOnly = val),
          ),
        ],
      ),
    );
  }

  // STEP 15: Preferred Roles
  Widget _buildStep15PreferredRoles(bool isDark) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('Preferred Project Roles', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: ['Flutter Developer', 'AI Engineer', 'Backend Developer', 'UI/UX Designer', 'Data Scientist', 'Project Manager', 'Founder'].map((role) {
              final isSelected = _preferredRoles.contains(role);
              return ChoiceChip(
                label: Text(role),
                selected: isSelected,
                selectedColor: AppColors.primary,
                labelStyle: TextStyle(color: isSelected ? Colors.white : (isDark ? Colors.white : Colors.black), fontSize: 12),
                onSelected: (selected) {
                  setState(() {
                    if (selected) {
                      _preferredRoles.add(role);
                    } else {
                      _preferredRoles.remove(role);
                    }
                  });
                },
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  // STEP 16: Review & Save
  Widget _buildStep16ReviewAndSave(bool isDark) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Center(
            child: CircleAvatar(
              radius: 40,
              backgroundColor: AppColors.success,
              child: Icon(Icons.check, color: Colors.white, size: 40),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Ready to Publish!',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          const Text(
            'All 16 setup onboarding steps are configured successfully. Review your summary profile dashboard before saving.',
            style: TextStyle(fontSize: 12, color: Colors.grey),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          PremiumCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSummaryLine('Name', '${_firstNameController.text} ${_lastNameController.text}'),
                _buildSummaryLine('Role Headline', _headlineController.text),
                _buildSummaryLine('Location', '${_cityController.text}, ${_stateController.text}'),
                _buildSummaryLine('Spoken Languages', _languagesList.map((l) => l['lang']).join(', ')),
                _buildSummaryLine('Availability Status', _availabilityStatus),
                _buildSummaryLine('Skills Count', '${_selectedSkills.length} selected'),
                _buildSummaryLine('Interests Count', '${_selectedInterests.length} selected'),
                _buildSummaryLine('GitHub Connected', _isGithubSynced ? 'Yes' : 'No'),
                _buildSummaryLine('LinkedIn Connected', _isLinkedInSynced ? 'Yes' : 'No'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryLine(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 11.5, color: Colors.grey)),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }
}
