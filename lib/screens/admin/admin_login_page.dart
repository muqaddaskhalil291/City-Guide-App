import 'package:flutter/material.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/custom_button.dart';
import '../../utils/colors.dart';
import '../../utils/validators.dart';
import '../../utils/constants.dart';
import '../../services/auth_service.dart';
import '../../app_routes.dart';

class AdminLoginPage extends StatefulWidget {
  const AdminLoginPage({Key? key}) : super(key: key);

  @override
  State<AdminLoginPage> createState() => _AdminLoginPageState();
}

class _AdminLoginPageState extends State<AdminLoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  // final _authService = AuthService();
  bool _isLoading = false;

  // Demo admin credentials
  static const String adminEmail = 'admin@cityguide.com';
  static const String adminPassword = 'admin123';

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      // Check admin credentials
      if (_emailController.text == adminEmail &&
          _passwordController.text == adminPassword) {
        setState(() => _isLoading = false);

        if (mounted) {
          AuthService.showMessage(
            context,
            'Welcome Admin!',
            isError: false,
          );

          // Navigate to admin dashboard
          await Future.delayed(const Duration(milliseconds: 500));
          if (mounted) {
            Navigator.pushReplacementNamed(context, AppRoutes.adminDashboard);
          }
        }
      } else {
        setState(() => _isLoading = false);

        if (mounted) {
          AuthService.showMessage(
            context,
            'Invalid admin credentials',
            isError: true,
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.primaryGradient,
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppConstants.largePadding),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Admin Icon
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          AppColors.primaryCyan.withOpacity(0.3),
                          Colors.transparent,
                        ],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primaryCyan.withOpacity(0.5),
                          blurRadius: 30,
                          spreadRadius: 10,
                        ),
                      ],
                    ),
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.backgroundCard,
                        border: Border.all(
                          color: AppColors.primaryCyan,
                          width: 3,
                        ),
                      ),
                      child: const Icon(
                        Icons.admin_panel_settings,
                        size: 60,
                        color: AppColors.primaryCyan,
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Admin Panel Title
                  const Text(
                    'Admin Panel',
                    style: TextStyle(
                      color: AppColors.textWhite,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    'City Guide Dashboard',
                    style: TextStyle(
                      color: AppColors.textLight.withOpacity(0.7),
                      fontSize: AppConstants.mediumFont,
                    ),
                  ),

                  const SizedBox(height: 40),

                  // Login Form
                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        // Email Field
                        CustomTextField(
                          controller: _emailController,
                          hintText: 'Admin Email',
                          icon: Icons.email_outlined,
                          keyboardType: TextInputType.emailAddress,
                          maxLines: 1,
                          validator: Validators.validateEmail,
                        ),

                        const SizedBox(height: 20),

                        // Password Field
                        CustomTextField(
                          controller: _passwordController,
                          hintText: 'Admin Password',
                          icon: Icons.lock_outline,
                          isPassword: true,
                          maxLines: 1,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter password';
                            }
                            return null;
                          },
                        ),

                        const SizedBox(height: 30),

                        // Login Button
                        CustomButton(
                          text: 'Login as Admin',
                          onPressed: _handleLogin,
                          isLoading: _isLoading,
                          icon: Icons.login,
                        ),

                        const SizedBox(height: 20),

                        // Demo Credentials Info
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: AppColors.primaryCyan.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: AppColors.primaryCyan.withOpacity(0.3),
                            ),
                          ),
                          child: Column(
                            children: [
                              const Row(
                                children: [
                                  Icon(
                                    Icons.info_outline,
                                    color: AppColors.primaryCyan,
                                    size: 20,
                                  ),
                                  SizedBox(width: 8),
                                  Text(
                                    'Demo Admin Credentials',
                                    style: TextStyle(
                                      color: AppColors.textWhite,
                                      fontSize: AppConstants.smallFont,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Email: $adminEmail\nPassword: $adminPassword',
                                style: TextStyle(
                                  color: AppColors.textLight.withOpacity(0.8),
                                  fontSize: AppConstants.smallFont,
                                  height: 1.5,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 30),

                        // Back to User Login
                        TextButton(
                          onPressed: () {
                            Navigator.pushReplacementNamed(
                                context, AppRoutes.login);
                          },
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.arrow_back,
                                color: AppColors.primaryCyan,
                                size: 18,
                              ),
                              SizedBox(width: 8),
                              Text(
                                'Back to User Login',
                                style: TextStyle(
                                  color: AppColors.primaryCyan,
                                  fontSize: AppConstants.mediumFont,
                                ),
                              ),
                            ],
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
    );
  }
}
