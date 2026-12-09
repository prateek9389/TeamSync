import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../core/widgets/premium_button.dart';
import '../../../../core/widgets/glass_container.dart';
import '../../../../core/providers/app_state_provider.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({Key? key}) : super(key: key);

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  
  late TextEditingController _nameController;
  late TextEditingController _roleController;
  late TextEditingController _bioController;
  late TextEditingController _locationController;
  late TextEditingController _githubController;
  late TextEditingController _linkedinController;
  late TextEditingController _portfolioController;
  
  // New setup fields
  late TextEditingController _schoolController;
  late TextEditingController _degreeController;
  late TextEditingController _yearController;
  late TextEditingController _certController;
  
  late String _availability;
  late String _preferredRole;
  bool _isLoading = false;
  
  String _resumeName = 'Resume_Prateek.pdf';
  bool _isUploadingResume = false;
  
  final List<String> _languagesOptions = ['English', 'Spanish', 'Hindi', 'German', 'Mandarin'];
  late List<String> _selectedLanguages;

  final List<String> _skillsOptions = ['Flutter', 'React', 'Go', 'Python', 'Figma', 'AWS', 'Solidity', 'Docker'];
  late List<String> _selectedSkills;

  @override
  void initState() {
    super.initState();
    final user = Provider.of<AppStateProvider>(context, listen: false).currentUser;
    
    _nameController = TextEditingController(text: user.name);
    _roleController = TextEditingController(text: user.role);
    _bioController = TextEditingController(text: user.bio);
    _locationController = TextEditingController(text: user.location);
    _githubController = TextEditingController(text: user.github);
    _linkedinController = TextEditingController(text: user.linkedin);
    _portfolioController = TextEditingController(text: user.portfolio);
    _availability = user.availability;
    
    _schoolController = TextEditingController(text: 'MIT');
    _degreeController = TextEditingController(text: 'B.S. Computer Science');
    _yearController = TextEditingController(text: '2027');
    _certController = TextEditingController(text: 'AWS Certified Cloud Practitioner');
    
    _preferredRole = 'AI Engineer';
    _selectedLanguages = ['English', 'Hindi'];
    _selectedSkills = List.from(user.skills);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _roleController.dispose();
    _bioController.dispose();
    _locationController.dispose();
    _githubController.dispose();
    _linkedinController.dispose();
    _portfolioController.dispose();
    _schoolController.dispose();
    _degreeController.dispose();
    _yearController.dispose();
    _certController.dispose();
    super.dispose();
  }

  void _handleUploadResume() {
    setState(() => _isUploadingResume = true);
    Future.delayed(const Duration(seconds: 1500 ~/ 1000), () {
      if (mounted) {
        setState(() {
          _isUploadingResume = false;
          _resumeName = 'Resume_Updated_2026.pdf';
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Resume uploaded successfully!'), backgroundColor: AppColors.success),
        );
      }
    });
  }

  void _handleSave() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      final state = Provider.of<AppStateProvider>(context, listen: false);

      Future.delayed(const Duration(seconds: 1), () {
        if (mounted) {
          state.updateProfile(
            name: _nameController.text,
            role: _roleController.text,
            bio: _bioController.text,
            location: _locationController.text,
            skills: _selectedSkills,
            interests: state.currentUser.interests,
            github: _githubController.text,
            linkedin: _linkedinController.text,
            portfolio: _portfolioController.text,
            availability: _availability,
          );

          setState(() {
            _isLoading = false;
          });

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Profile updated successfully!'), backgroundColor: AppColors.success),
          );
          Navigator.pop(context);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Profile'),
      ),
      body: Stack(
        children: [
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Core Info Card
                    _buildSubHeader('CORE INFO', isDark),
                    GlassContainer(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          CustomTextField(
                            controller: _nameController,
                            labelText: 'Full Name',
                            prefixIcon: Icons.person_outline,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter your name';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 16),
                          CustomTextField(
                            controller: _roleController,
                            labelText: 'Professional Role',
                            prefixIcon: Icons.work_outline,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter your role';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 16),
                          CustomTextField(
                            controller: _bioController,
                            labelText: 'Bio',
                            maxLines: 3,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please write a short bio';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 16),
                          CustomTextField(
                            controller: _locationController,
                            labelText: 'Location',
                            prefixIcon: Icons.location_on_outlined,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter location';
                              }
                              return null;
                            },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Setup Settings (Preferred Role & Availability)
                    _buildSubHeader('PREFERENCES & SETUP', isDark),
                    GlassContainer(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _buildDropdownField(
                            label: 'Preferred Project Role',
                            value: _preferredRole,
                            items: ['AI Engineer', 'Lead Developer', 'UI/UX Designer', 'Product Manager', 'Research Assistant'],
                            onChanged: (val) {
                              if (val != null) setState(() => _preferredRole = val);
                            },
                            isDark: isDark,
                          ),
                          const SizedBox(height: 16),
                          _buildDropdownField(
                            label: 'Availability Status',
                            value: _availability,
                            items: ['Full-Time', 'Part-Time', 'Weekends Only', 'Not Available'],
                            onChanged: (val) {
                              if (val != null) setState(() => _availability = val);
                            },
                            isDark: isDark,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Education & Certifications
                    _buildSubHeader('EDUCATION & CREDENTIALS', isDark),
                    GlassContainer(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          CustomTextField(
                            controller: _schoolController,
                            labelText: 'College / University',
                            prefixIcon: Icons.school_outlined,
                          ),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              Expanded(
                                child: CustomTextField(
                                  controller: _degreeController,
                                  labelText: 'Degree',
                                  hintText: 'e.g. B.S. CS',
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: CustomTextField(
                                  controller: _yearController,
                                  labelText: 'Graduation Year',
                                  hintText: 'e.g. 2027',
                                  keyboardType: TextInputType.number,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          CustomTextField(
                            controller: _certController,
                            labelText: 'Certifications',
                            prefixIcon: Icons.verified_outlined,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Resume Upload Card
                    _buildSubHeader('RESUME FILE', isDark),
                    GlassContainer(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.picture_as_pdf, color: AppColors.error, size: 28),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(_resumeName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                                    const Text('PDF formats up to 5MB are accepted.', style: TextStyle(fontSize: 10, color: Colors.grey)),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              onPressed: _handleUploadResume,
                              icon: _isUploadingResume
                                  ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, valueColor: AlwaysStoppedAnimation<Color>(Colors.white)))
                                  : const Icon(Icons.cloud_upload_outlined, size: 16),
                              label: Text(_isUploadingResume ? 'Uploading...' : 'Upload New Resume'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primary,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Dynamic Lists Selector (Languages & Skills)
                    _buildSubHeader('SKILLS & LANGUAGES', isDark),
                    GlassContainer(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const Text('Skills Tech Stack', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: _skillsOptions.map((skill) {
                              final isSelected = _selectedSkills.contains(skill);
                              return FilterChip(
                                label: Text(skill),
                                selected: isSelected,
                                selectedColor: AppColors.primary.withOpacity(0.2),
                                checkmarkColor: AppColors.primary,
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
                          const SizedBox(height: 16),
                          const Text('Spoken Languages', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: _languagesOptions.map((lang) {
                              final isSelected = _selectedLanguages.contains(lang);
                              return FilterChip(
                                label: Text(lang),
                                selected: isSelected,
                                selectedColor: AppColors.accent.withOpacity(0.2),
                                checkmarkColor: AppColors.accent,
                                onSelected: (selected) {
                                  setState(() {
                                    if (selected) {
                                      _selectedLanguages.add(lang);
                                    } else {
                                      _selectedLanguages.remove(lang);
                                    }
                                  });
                                },
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Social Channels Card
                    _buildSubHeader('CONNECTED SOCIALS', isDark),
                    GlassContainer(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          CustomTextField(
                            controller: _githubController,
                            labelText: 'GitHub Profile URL',
                            prefixIcon: Icons.code,
                          ),
                          const SizedBox(height: 16),
                          CustomTextField(
                            controller: _linkedinController,
                            labelText: 'LinkedIn Profile URL',
                            prefixIcon: Icons.business,
                          ),
                          const SizedBox(height: 16),
                          CustomTextField(
                            controller: _portfolioController,
                            labelText: 'Personal Website URL',
                            prefixIcon: Icons.language,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),

                    // Save CTA Button
                    PremiumButton(
                      text: 'Save & Sync Changes',
                      isLoading: _isLoading,
                      onPressed: _handleSave,
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSubHeader(String label, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(left: 4.0, bottom: 8.0),
      child: Text(
        label,
        style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1.2, color: Colors.grey),
      ),
    );
  }

  Widget _buildDropdownField({
    required String label,
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
    required bool isDark,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(label, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: isDark ? AppColors.cardDark : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: isDark ? AppColors.borderDark : AppColors.borderLight, width: 1.5),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              icon: const Icon(Icons.keyboard_arrow_down),
              dropdownColor: isDark ? AppColors.cardDark : Colors.white,
              style: TextStyle(color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight, fontSize: 14),
              onChanged: onChanged,
              items: items.map<DropdownMenuItem<String>>((String val) {
                return DropdownMenuItem<String>(
                  value: val,
                  child: Text(val),
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }
}
