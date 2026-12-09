import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../core/widgets/premium_button.dart';
import '../../../../core/widgets/glass_container.dart';
import 'login_screen.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({Key? key}) : super(key: key);

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _isLoading = false;

  double _strengthScore = 0.0;
  String _strengthText = 'Very Weak';
  Color _strengthColor = AppColors.error;

  @override
  void initState() {
    super.initState();
    _passwordController.addListener(_calculatePasswordStrength);
  }

  @override
  void dispose() {
    _passwordController.removeListener(_calculatePasswordStrength);
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _calculatePasswordStrength() {
    final text = _passwordController.text;
    if (text.isEmpty) {
      setState(() {
        _strengthScore = 0.0;
        _strengthText = 'Very Weak';
        _strengthColor = AppColors.error;
      });
      return;
    }

    double score = 0.15;
    if (text.length >= 6) score += 0.2;
    if (text.length >= 10) score += 0.25;
    if (RegExp(r'[0-9]').hasMatch(text)) score += 0.2;
    if (RegExp(r'[A-Z]').hasMatch(text)) score += 0.1;
    if (RegExp(r'[!@#\$&*~]').hasMatch(text)) score += 0.1;

    score = score.clamp(0.0, 1.0);

    setState(() {
      _strengthScore = score;
      if (score < 0.4) {
        _strengthText = 'Weak 🔴';
        _strengthColor = AppColors.error;
      } else if (score < 0.75) {
        _strengthText = 'Fairly Strong 🟡';
        _strengthColor = AppColors.warning;
      } else {
        _strengthText = 'Extremely Strong 🔥';
        _strengthColor = AppColors.success;
      }
    });
  }

  void _handleReset() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      // Simulate API submit
      Future.delayed(const Duration(seconds: 1500 ~/ 1000), () {
        if (mounted) {
          setState(() {
            _isLoading = false;
          });
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (context) {
              return AlertDialog(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.check_circle_outline, color: AppColors.success, size: 64),
                    const SizedBox(height: 16),
                    const Text('Password Reset Successful', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(height: 8),
                    const Text('Your login password was updated. Please sign in.', textAlign: TextAlign.center, style: TextStyle(fontSize: 12)),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: PremiumButton(
                        text: 'Sign In Now',
                        onPressed: () {
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(builder: (context) => const LoginScreen()),
                            (route) => false,
                          );
                        },
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.bgDark : AppColors.bgLight,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Stack(
        children: [
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Center(
                        child: Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            color: isDark ? AppColors.cardDark : Colors.white,
                            shape: BoxShape.circle,
                            border: Border.all(color: isDark ? AppColors.borderDark : AppColors.borderLight),
                          ),
                          child: const Icon(Icons.lock_open_outlined, color: AppColors.primary, size: 40),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        'Set New Password',
                        style: AppTypography.h1(isDark: isDark).copyWith(fontSize: 28),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Create a strong, unique password to secure your co-founder developer profile.',
                        style: AppTypography.bodyMedium(isDark: isDark),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 36),
                      GlassContainer(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomTextField(
                              controller: _passwordController,
                              labelText: 'New Password',
                              hintText: '••••••••',
                              prefixIcon: Icons.lock_outline,
                              isPassword: true,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter password';
                                }
                                if (value.length < 6) {
                                  return 'Password must be at least 6 characters';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 8),
                            // Password strength bar indicator
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text('Password Strength:', style: TextStyle(fontSize: 10, color: Colors.grey)),
                                Text(_strengthText, style: TextStyle(fontSize: 10, color: _strengthColor, fontWeight: FontWeight.bold)),
                              ],
                            ),
                            const SizedBox(height: 6),
                            LinearProgressIndicator(
                              value: _strengthScore,
                              backgroundColor: isDark ? Colors.white10 : Colors.black12,
                              valueColor: AlwaysStoppedAnimation<Color>(_strengthColor),
                            ),
                            const SizedBox(height: 20),
                            CustomTextField(
                              controller: _confirmPasswordController,
                              labelText: 'Confirm Password',
                              hintText: '••••••••',
                              prefixIcon: Icons.lock_clock_outlined,
                              isPassword: true,
                              validator: (value) {
                                if (value != _passwordController.text) {
                                  return 'Passwords do not match';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 24),
                            SizedBox(
                              width: double.infinity,
                              child: PremiumButton(
                                text: 'Update Password',
                                isLoading: _isLoading,
                                onPressed: _handleReset,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
