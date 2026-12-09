import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/premium_button.dart';
import '../../../../core/widgets/glass_container.dart';
import 'choose_skills_screen.dart';

class ChooseInterestsScreen extends StatefulWidget {
  const ChooseInterestsScreen({Key? key}) : super(key: key);

  @override
  State<ChooseInterestsScreen> createState() => _ChooseInterestsScreenState();
}

class _ChooseInterestsScreenState extends State<ChooseInterestsScreen> {
  final List<String> _interestsList = [
    'AI Agents', 'LLMs & RAG', 'Fintech', 'GreenTech',
    'Open Source', 'SaaS Products', 'Web3 & DeFi', 'Mobile Apps',
    'Robotics & IoT', 'Developer Tools', 'EdTech', 'HealthTech',
    'Cybersecurity', 'BioTech', 'Game Dev'
  ];

  final List<String> _selectedInterests = [];

  void _toggleInterest(String interest) {
    setState(() {
      if (_selectedInterests.contains(interest)) {
        _selectedInterests.remove(interest);
      } else {
        _selectedInterests.add(interest);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Stack(
        children: [
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 20),
                  // Progress header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'STEP 1 OF 3',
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
                          widthFactor: 0.33,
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
                    'What are you interested in?',
                    style: AppTypography.h1(isDark: isDark).copyWith(
                      fontSize: 30,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Choose at least 3 topics to personalize your team feed and AI matching recommendations.',
                    style: AppTypography.bodyMedium(isDark: isDark),
                  ),
                  const SizedBox(height: 28),
                  Expanded(
                    child: GlassContainer(
                      padding: const EdgeInsets.all(20),
                      child: SingleChildScrollView(
                        child: Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          children: _interestsList.map((interest) {
                            final isSelected = _selectedInterests.contains(interest);
                            return InkWell(
                              onTap: () => _toggleInterest(interest),
                              borderRadius: BorderRadius.circular(20),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                                decoration: BoxDecoration(
                                  gradient: isSelected ? AppColors.primaryGradient : null,
                                  color: isSelected
                                      ? null
                                      : (isDark ? AppColors.cardDark.withOpacity(0.4) : Colors.white),
                                  borderRadius: BorderRadius.circular(24),
                                  border: Border.all(
                                    color: isSelected
                                        ? Colors.transparent
                                        : (isDark ? AppColors.borderDark : AppColors.borderLight),
                                    width: 1.5,
                                  ),
                                  boxShadow: isSelected
                                      ? [
                                          BoxShadow(
                                            color: AppColors.primary.withOpacity(0.3),
                                            blurRadius: 10,
                                            offset: const Offset(0, 4),
                                          )
                                        ]
                                      : null,
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    if (isSelected)
                                      const Padding(
                                        padding: EdgeInsets.only(right: 6),
                                        child: Icon(Icons.check, color: Colors.white, size: 16),
                                      ),
                                    Text(
                                      interest,
                                      style: TextStyle(
                                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                                        color: isSelected
                                            ? Colors.white
                                            : (isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight),
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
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
                    onPressed: _selectedInterests.length >= 3
                        ? () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ChooseSkillsScreen(
                                  selectedInterests: _selectedInterests,
                                ),
                              ),
                            );
                          }
                        : null, // Disabled if less than 3 selected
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
