import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../core/widgets/premium_button.dart';
import '../../../../core/widgets/glass_container.dart';
import '../../../../core/providers/app_state_provider.dart';
import '../../../../core/constants/dummy_data.dart';

class CreateTeamScreen extends StatefulWidget {
  const CreateTeamScreen({Key? key}) : super(key: key);

  @override
  State<CreateTeamScreen> createState() => _CreateTeamScreenState();
}

class _CreateTeamScreenState extends State<CreateTeamScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descController = TextEditingController();
  final _skillsController = TextEditingController();
  
  double _maxCapacity = 4.0;
  String _projectType = 'Hackathon';
  String _visibility = 'Public';
  final List<String> _skillsNeeded = [];
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    _skillsController.dispose();
    super.dispose();
  }

  void _addSkill() {
    final skill = _skillsController.text.trim();
    if (skill.isNotEmpty && !_skillsNeeded.contains(skill)) {
      setState(() {
        _skillsNeeded.add(skill);
        _skillsController.clear();
      });
    }
  }

  void _handleSubmit() {
    if (_formKey.currentState!.validate()) {
      if (_skillsNeeded.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please add at least one required skill.'), backgroundColor: AppColors.error),
        );
        return;
      }

      setState(() {
        _isLoading = true;
      });

      final state = Provider.of<AppStateProvider>(context, listen: false);

      final newTeam = TeamModel(
        id: 'team_${DateTime.now().millisecondsSinceEpoch}',
        name: _nameController.text,
        description: _descController.text,
        logo: 'https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?w=100&auto=format&fit=crop&q=80',
        leader: state.currentUser,
        members: [state.currentUser],
        requiredSkills: _skillsNeeded,
        maxMembers: _maxCapacity.toInt(),
        projectType: _projectType,
        visibility: _visibility,
        deadline: DateTime.now().add(const Duration(days: 30)),
        progress: 0.0,
        applications: [],
      );

      Future.delayed(const Duration(seconds: 1200 ~/ 1000), () {
        if (mounted) {
          state.createTeam(newTeam);
          setState(() {
            _isLoading = false;
          });
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Team created successfully!'), backgroundColor: AppColors.success),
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
        title: const Text('Create New Team'),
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
                    GlassContainer(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          CustomTextField(
                            controller: _nameController,
                            labelText: 'Team Name',
                            hintText: 'Agentic Coders',
                            prefixIcon: Icons.edit_outlined,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter team name';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 16),
                          CustomTextField(
                            controller: _descController,
                            labelText: 'Project Description',
                            hintText: 'Describe the project goals, target milestones, and tech stack...',
                            maxLines: 4,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please write a brief description';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Project Type',
                                      style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight),
                                    ),
                                    const SizedBox(height: 8),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 12),
                                      decoration: BoxDecoration(
                                        color: isDark ? AppColors.cardDark : Colors.white,
                                        borderRadius: BorderRadius.circular(16),
                                        border: Border.all(color: isDark ? AppColors.borderDark : AppColors.borderLight, width: 1.5),
                                      ),
                                      child: DropdownButtonHideUnderline(
                                        child: DropdownButton<String>(
                                          value: _projectType,
                                          dropdownColor: isDark ? AppColors.cardDark : Colors.white,
                                          style: TextStyle(color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight),
                                          onChanged: (val) {
                                            if (val != null) setState(() => _projectType = val);
                                          },
                                          items: ['Hackathon', 'Startup', 'Research', 'Freelance'].map((val) {
                                            return DropdownMenuItem(value: val, child: Text(val));
                                          }).toList(),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Visibility',
                                      style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight),
                                    ),
                                    const SizedBox(height: 8),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 12),
                                      decoration: BoxDecoration(
                                        color: isDark ? AppColors.cardDark : Colors.white,
                                        borderRadius: BorderRadius.circular(16),
                                        border: Border.all(color: isDark ? AppColors.borderDark : AppColors.borderLight, width: 1.5),
                                      ),
                                      child: DropdownButtonHideUnderline(
                                        child: DropdownButton<String>(
                                          value: _visibility,
                                          dropdownColor: isDark ? AppColors.cardDark : Colors.white,
                                          style: TextStyle(color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight),
                                          onChanged: (val) {
                                            if (val != null) setState(() => _visibility = val);
                                          },
                                          items: ['Public', 'Private'].map((val) {
                                            return DropdownMenuItem(value: val, child: Text(val));
                                          }).toList(),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          // Maximum Capacity Slider
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Max Members capacity',
                                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight),
                                  ),
                                  Text(
                                    '${_maxCapacity.toInt()} Members',
                                    style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary),
                                  ),
                                ],
                              ),
                              Slider(
                                value: _maxCapacity,
                                min: 2,
                                max: 10,
                                divisions: 8,
                                activeColor: AppColors.primary,
                                inactiveColor: isDark ? AppColors.borderDark : AppColors.borderLight,
                                onChanged: (val) {
                                  setState(() {
                                    _maxCapacity = val;
                                  });
                                },
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          // Required Skills builder
                          Row(
                            children: [
                              Expanded(
                                child: CustomTextField(
                                  controller: _skillsController,
                                  labelText: 'Required Skills',
                                  hintText: 'Figma, Node.js...',
                                  prefixIcon: Icons.tune,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Padding(
                                padding: const EdgeInsets.only(top: 24.0),
                                child: Container(
                                  height: 52,
                                  decoration: BoxDecoration(
                                    color: AppColors.primary,
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: IconButton(
                                    icon: const Icon(Icons.add, color: Colors.white),
                                    onPressed: _addSkill,
                                  ),
                                ),
                              )
                            ],
                          ),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: _skillsNeeded.map((skill) {
                              return Chip(
                                label: Text(skill),
                                deleteIcon: const Icon(Icons.close, size: 14),
                                onDeleted: () {
                                  setState(() {
                                    _skillsNeeded.remove(skill);
                                  });
                                },
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                backgroundColor: isDark ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9),
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),
                    PremiumButton(
                      text: 'Create Team',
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
