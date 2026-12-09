import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../core/widgets/premium_button.dart';
import '../../../../core/widgets/glass_container.dart';
import '../../../../core/utils/app_responsive.dart';
import '../../../main_navigation/screens/main_navigation_wrapper.dart';
import 'register_screen.dart';
import 'forgot_password_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(vsync: this, duration: const Duration(milliseconds: 1000));
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeOut),
    );
    _fadeController.forward();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  void _handleLogin() {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => const MainNavigationWrapper(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return SlideTransition(
            position: Tween<Offset>(begin: const Offset(1, 0), end: Offset.zero).animate(animation),
            child: child,
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final r = AppResponsive.of(context);

    return Scaffold(
      backgroundColor: isDark ? AppColors.bgDark : AppColors.bgLight,
      body: Stack(
        children: [
          // Background glow blobs
          Positioned(
            top: -100, left: -100,
            child: Container(
              width: 300, height: 300,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            bottom: -80, right: -80,
            child: Container(
              width: 250, height: 250,
              decoration: BoxDecoration(
                color: AppColors.secondary.withValues(alpha: 0.08),
                shape: BoxShape.circle,
              ),
            ),
          ),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: r.horizontalPadding, vertical: 24),
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: // On tablet/desktop: constrain to a narrower column
                  r.isWide
                    ? Center(
                        child: ConstrainedBox(
                          constraints: BoxConstraints(maxWidth: r.formMaxWidth),
                          child: _buildForm(context, isDark, r),
                        ),
                      )
                    : _buildForm(context, isDark, r),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildForm(BuildContext context, bool isDark, AppResponsive r) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: r.isWide ? 92 : 80,
              height: r.isWide ? 92 : 80,
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.35),
                    blurRadius: 20, offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Center(
                child: Icon(Icons.insights_outlined, color: Colors.white, size: r.isWide ? 46 : 40),
              ),
            ),
          ),
          SizedBox(height: r.spacingLG),
          Text(
            'Welcome Back',
            style: AppTypography.h1(isDark: isDark).copyWith(
              fontSize: r.isWide ? 36 : 32,
              letterSpacing: -0.5,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            'Discover your next startup, research or hackathon team',
            style: AppTypography.bodyMedium(isDark: isDark),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: r.spacingLG),
          GlassContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                CustomTextField(
                  controller: _emailController,
                  labelText: 'Email Address',
                  hintText: 'alex.rivera@stanford.edu',
                  prefixIcon: Icons.email_outlined,
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 20),
                CustomTextField(
                  controller: _passwordController,
                  labelText: 'Password',
                  hintText: '••••••••',
                  prefixIcon: Icons.lock_outline,
                  isPassword: true,
                ),
                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const ForgotPasswordScreen()));
                    },
                    child: Text(
                      'Forgot Password?',
                      style: TextStyle(
                        color: isDark ? AppColors.accent : AppColors.primary,
                        fontWeight: FontWeight.w600, fontSize: 14,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                PremiumButton(text: 'Sign In', isLoading: _isLoading, onPressed: _handleLogin),
              ],
            ),
          ),
          SizedBox(height: r.spacingLG),
          Row(
            children: [
              Expanded(child: Divider(color: isDark ? AppColors.borderDark : AppColors.borderLight)),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text('Or continue with', style: AppTypography.bodySmall(isDark: isDark)),
              ),
              Expanded(child: Divider(color: isDark ? AppColors.borderDark : AppColors.borderLight)),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildSocialButton(Icons.code_outlined, 'GitHub', isDark, r),
              const SizedBox(width: 16),
              _buildSocialButton(Icons.g_mobiledata, 'Google', isDark, r),
              const SizedBox(width: 16),
              _buildSocialButton(Icons.business_center_outlined, 'LinkedIn', isDark, r),
            ],
          ),
          SizedBox(height: r.spacingXL),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Don't have an account? ", style: AppTypography.bodyMedium(isDark: isDark)),
              GestureDetector(
                onTap: () {
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const RegisterScreen()));
                },
                child: Text(
                  'Sign Up',
                  style: TextStyle(
                    color: isDark ? AppColors.accent : AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildSocialButton(IconData icon, String label, bool isDark, AppResponsive r) {
    return InkWell(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Simulating authentication via $label...'), backgroundColor: AppColors.success),
        );
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: r.isWide ? 88 : 72,
        height: r.isWide ? 58 : 52,
        decoration: BoxDecoration(
          color: isDark ? AppColors.cardDark : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: isDark ? AppColors.borderDark : AppColors.borderLight),
        ),
        child: Icon(icon, color: isDark ? Colors.white : Colors.black87, size: r.isWide ? 30 : 28),
      ),
    );
  }
}
