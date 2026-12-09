import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../core/widgets/premium_button.dart';
import '../../../../core/widgets/glass_container.dart';
import '../../../../core/providers/app_state_provider.dart';
import '../../../main_navigation/screens/main_navigation_wrapper.dart';
import '../../../profile/presentation/screens/profile_setup_wizard.dart';

class CompleteProfileScreen extends StatefulWidget {
  final List<String> interests;
  final List<String> skills;

  const CompleteProfileScreen({
    Key? key,
    required this.interests,
    required this.skills,
  }) : super(key: key);

  @override
  State<CompleteProfileScreen> createState() => _CompleteProfileScreenState();
}

class _CompleteProfileScreenState extends State<CompleteProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _bioController = TextEditingController();
  final _locationController = TextEditingController();
  final _githubController = TextEditingController();
  final _linkedinController = TextEditingController();
  final _portfolioController = TextEditingController();
  
  String _availability = 'Full-Time';
  bool _isLoading = false;

  @override
  void dispose() {
    _bioController.dispose();
    _locationController.dispose();
    _githubController.dispose();
    _linkedinController.dispose();
    _portfolioController.dispose();
    super.dispose();
  }

  void _handleSubmit() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      // Update provider details
      Provider.of<AppStateProvider>(context, listen: false).updateProfile(
        name: 'Prateek Sharma', // Registered user name mock
        role: 'Mobile Developer & Architect',
        bio: _bioController.text,
        location: _locationController.text,
        skills: widget.skills,
        interests: widget.interests,
        github: _githubController.text,
        linkedin: _linkedinController.text,
        portfolio: _portfolioController.text,
        availability: _availability,
      );

      Future.delayed(const Duration(seconds: 1200 ~/ 1000), () {
        if (mounted) {
          setState(() {
            _isLoading = false;
          });
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(
              builder: (context) => ProfileSetupWizardScreen(
                initialInterests: widget.interests,
                initialSkills: widget.skills,
              ),
            ),
            (route) => false,
          );
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Stack(
        children: [
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Progress header
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'STEP 3 OF 3',
                          style: AppTypography.label(isDark: isDark).copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                        Container(
                          width: 80,
                          height: 6,
                          decoration: BoxDecoration(
                            color: isDark ? AppColors.borderDark : AppColors.borderLight,
                            borderRadius: BorderRadius.circular(3),
                          ),
                          child: FractionallySizedBox(
                            alignment: Alignment.centerLeft,
                            widthFactor: 1.0,
                            child: Container(
                              decoration: BoxDecoration(
                                gradient: AppColors.primaryGradient,
                                borderRadius: BorderRadius.circular(3),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Complete Profile',
                      style: AppTypography.h1(isDark: isDark).copyWith(
                        fontSize: 30,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Provide structural context about your profile to finish setting up your account.',
                      style: AppTypography.bodyMedium(isDark: isDark),
                    ),
                    const SizedBox(height: 28),
                    GlassContainer(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          CustomTextField(
                            controller: _bioController,
                            labelText: 'Short Professional Bio',
                            hintText: 'Passionate Flutter coder building scalable mobile platforms...',
                            maxLines: 3,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                  return 'Please write a brief bio';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 16),
                          CustomTextField(
                            controller: _locationController,
                            labelText: 'Location',
                            hintText: 'New Delhi, India',
                            prefixIcon: Icons.location_on_outlined,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                  return 'Please specify your location';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 16),
                          CustomTextField(
                            controller: _githubController,
                            labelText: 'GitHub Profile (Optional)',
                            hintText: 'github.com/prateek',
                            prefixIcon: Icons.code_outlined,
                          ),
                          const SizedBox(height: 16),
                          CustomTextField(
                            controller: _linkedinController,
                            labelText: 'LinkedIn Profile (Optional)',
                            hintText: 'linkedin.com/in/prateek',
                            prefixIcon: Icons.business_outlined,
                          ),
                          const SizedBox(height: 16),
                          CustomTextField(
                            controller: _portfolioController,
                            labelText: 'Portfolio Website (Optional)',
                            hintText: 'prateek.dev',
                            prefixIcon: Icons.language_outlined,
                          ),
                          const SizedBox(height: 20),
                          // Availability Dropdown
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Availability Status',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 16),
                                decoration: BoxDecoration(
                                  color: isDark ? AppColors.cardDark : Colors.white,
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: isDark ? AppColors.borderDark : AppColors.borderLight,
                                    width: 1.5,
                                  ),
                                ),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton<String>(
                                    value: _availability,
                                    isExpanded: true,
                                    icon: const Icon(Icons.keyboard_arrow_down),
                                    dropdownColor: isDark ? AppColors.cardDark : Colors.white,
                                    style: TextStyle(
                                      color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                                      fontSize: 15,
                                    ),
                                    onChanged: (String? newValue) {
                                      if (newValue != null) {
                                        setState(() {
                                          _availability = newValue;
                                        });
                                      }
                                    },
                                    items: <String>['Full-Time', 'Part-Time', 'Weekends Only', 'Not Available']
                                        .map<DropdownMenuItem<String>>((String value) {
                                      return DropdownMenuItem<String>(
                                        value: value,
                                        child: Text(value),
                                      );
                                    }).toList(),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 30),
                    PremiumButton(
                      text: 'Complete Setup',
                      isLoading: _isLoading,
                      onPressed: _handleSubmit,
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
