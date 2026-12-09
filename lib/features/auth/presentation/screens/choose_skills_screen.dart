import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/premium_button.dart';
import '../../../../core/widgets/glass_container.dart';
import 'complete_profile_screen.dart';

class ChooseSkillsScreen extends StatefulWidget {
  final List<String> selectedInterests;

  const ChooseSkillsScreen({
    Key? key,
    required this.selectedInterests,
  }) : super(key: key);

  @override
  State<ChooseSkillsScreen> createState() => _ChooseSkillsScreenState();
}

class _ChooseSkillsScreenState extends State<ChooseSkillsScreen> {
  final List<String> _skillsList = [
    'Flutter', 'React', 'React Native', 'Swift', 'Kotlin',
    'Python', 'Go', 'TypeScript', 'Node.js', 'PyTorch',
    'FastAPI', 'Rust', 'Docker', 'Kubernetes', 'AWS',
    'PostgreSQL', 'Figma', 'Adobe XD', 'Sketch', 'Financial Modeling',
    'Market Research', 'SEO', 'Solidity', 'Web3.js', 'System Design'
  ];

  final List<String> _selectedSkills = [];

  void _toggleSkill(String skill) {
    setState(() {
      if (_selectedSkills.contains(skill)) {
        _selectedSkills.remove(skill);
      } else {
        _selectedSkills.add(skill);
      }
    });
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
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Progress header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'STEP 2 OF 3',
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
                          widthFactor: 0.66,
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
                    'Select your expertise',
                    style: AppTypography.h1(isDark: isDark).copyWith(
                      fontSize: 30,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Choose skills you have. They will be displayed on your profile card & cross-matched with team requirements.',
                    style: AppTypography.bodyMedium(isDark: isDark),
                  ),
                  const SizedBox(height: 28),
                  Expanded(
                    child: GlassContainer(
                      padding: const EdgeInsets.all(20),
                      child: SingleChildScrollView(
                        child: Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: _skillsList.map((skill) {
                            final isSelected = _selectedSkills.contains(skill);
                            return FilterChip(
                              label: Text(skill),
                              selected: isSelected,
                              onSelected: (_) => _toggleSkill(skill),
                              selectedColor: AppColors.primary.withOpacity(0.2),
                              checkmarkColor: AppColors.primary,
                              labelStyle: TextStyle(
                                color: isSelected
                                    ? AppColors.primary
                                    : (isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight),
                                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                              ),
                              backgroundColor: isDark ? AppColors.cardDark : Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                                side: BorderSide(
                                  color: isSelected
                                      ? AppColors.primary
                                      : (isDark ? AppColors.borderDark : AppColors.borderLight),
                                  width: 1.5,
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  PremiumButton(
                    text: 'Next Step',
                    onPressed: _selectedSkills.isNotEmpty
                        ? () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => CompleteProfileScreen(
                                  interests: widget.selectedInterests,
                                  skills: _selectedSkills,
                                ),
                              ),
                            );
                          }
                        : null,
                  ),
                  const SizedBox(height: 10),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
