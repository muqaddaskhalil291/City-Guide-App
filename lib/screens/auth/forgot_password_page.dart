import 'package:flutter/material.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/custom_button.dart';
import '../../utils/colors.dart';
import '../../utils/validators.dart';
import '../../utils/constants.dart';
import '../../app_routes.dart';
import '../../services/auth_service.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({Key? key}) : super(key: key);

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _authService = AuthService();
  
  bool _isLoading = false;
  bool _emailSent = false;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  
  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );
    
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0.0, 0.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic,
    ));
    
    _animationController.forward();
  }
  
  @override
  void dispose() {
    _emailController.dispose();
    _animationController.dispose();
    super.dispose();
  }
  
  Future<void> _handleResetPassword() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      
      final result = await _authService.resetPassword(
        _emailController.text.trim(),
      );
      
      setState(() => _isLoading = false);
      
      if (mounted) {
        if (result['success']) {
          setState(() => _emailSent = true);
        }
        
        AuthService.showMessage(
          context,
          result['message'],
          isError: !result['success'],
        );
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
        child: Stack(
          children: [
            // Animated Background Circles
            _buildBackgroundCircles(),
            
            // Main Content
            SafeArea(
              child: SingleChildScrollView(
                child: SizedBox(
                  height: MediaQuery.of(context).size.height -
                      MediaQuery.of(context).padding.top,
                  child: Column(
                    children: [
                      // Back Button
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Align(
                          alignment: Alignment.topLeft,
                          child: IconButton(
                            icon: const Icon(
                              Icons.arrow_back_ios,
                              color: AppColors.textWhite,
                            ),
                            onPressed: () => AppRoutes.popRoute(context),
                          ),
                        ),
                      ),
                      
                      // Main Content
                      Expanded(
                        child: Center(
                          child: FadeTransition(
                            opacity: _fadeAnimation,
                            child: SlideTransition(
                              position: _slideAnimation,
                              child: Padding(
                                padding: const EdgeInsets.all(
                                  AppConstants.extraLargePadding,
                                ),
                                child: ConstrainedBox(
                                  constraints:
                                      const BoxConstraints(maxWidth: 450),
                                  child: _emailSent
                                      ? _buildSuccessView()
                                      : _buildResetForm(),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildResetForm() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Icon
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.primaryCyan.withOpacity(0.2),
            boxShadow: [
              BoxShadow(
                color: AppColors.primaryCyan.withOpacity(0.3),
                blurRadius: 30,
                spreadRadius: 5,
              ),
            ],
          ),
          child: const Icon(
            Icons.lock_reset,
            size: 60,
            color: AppColors.primaryCyan,
          ),
        ),
        const SizedBox(height: 40),
        
        // Title
        const Text(
          'Forgot Password?',
          style: TextStyle(
            color: AppColors.textWhite,
            fontSize: AppConstants.headerFont,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        
        // Description
        Text(
          'No worries! Enter your email address and we\'ll send you a link to reset your password.',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColors.textLight.withOpacity(0.7),
            fontSize: AppConstants.mediumFont,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 40),
        
        // Form
        Form(
          key: _formKey,
          child: Column(
            children: [
              // Email Field
              CustomTextField(
                controller: _emailController,
                hintText: 'Email',
                icon: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
                validator: Validators.validateEmail,
                 maxLines: 1,
              ),
              const SizedBox(height: 30),
              
              // Reset Password Button
              CustomButton(
                text: 'Send Reset Link',
                onPressed: _handleResetPassword,
                isLoading: _isLoading,
                icon: Icons.send,
              ),
              const SizedBox(height: 24),
              
              // Back to Login
              TextButton(
                onPressed: () {
                  AppRoutes.navigateToLogin(context);
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.arrow_back,
                      color: AppColors.primaryCyan,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Back to Login',
                      style: TextStyle(
                        color: AppColors.textLight.withOpacity(0.7),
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
    );
  }
  
  Widget _buildSuccessView() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Success Icon
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.success.withOpacity(0.2),
            boxShadow: [
              BoxShadow(
                color: AppColors.success.withOpacity(0.3),
                blurRadius: 30,
                spreadRadius: 5,
              ),
            ],
          ),
          child: const Icon(
            Icons.mark_email_read,
            size: 60,
            color: AppColors.success,
          ),
        ),
        const SizedBox(height: 40),
        
        // Success Title
        const Text(
          'Email Sent!',
          style: TextStyle(
            color: AppColors.textWhite,
            fontSize: AppConstants.headerFont,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        
        // Success Description
        Text(
          'We\'ve sent a password reset link to\n${_emailController.text}',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColors.textLight.withOpacity(0.7),
            fontSize: AppConstants.mediumFont,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 12),
        
        Text(
          'Please check your inbox and follow the instructions to reset your password.',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColors.textGrey.withOpacity(0.8),
            fontSize: AppConstants.smallFont,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 40),
        
        // Resend Button
        CustomButton(
          text: 'Resend Email',
          onPressed: () {
            setState(() {
              _emailSent = false;
            });
          },
          icon: Icons.refresh,
        ),
        const SizedBox(height: 16),
        
        // Back to Login Button
        TextButton(
          onPressed: () {
            AppRoutes.navigateToLogin(context);
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.arrow_back,
                color: AppColors.primaryCyan,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                'Back to Login',
                style: TextStyle(
                  color: AppColors.textLight.withOpacity(0.7),
                  fontSize: AppConstants.mediumFont,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
  
  Widget _buildBackgroundCircles() {
    return Stack(
      children: [
        Positioned(
          top: -100,
          right: -100,
          child: Container(
            width: 300,
            height: 300,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  AppColors.primaryCyan.withOpacity(0.2),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
        Positioned(
          bottom: -150,
          left: -150,
          child: Container(
            width: 400,
            height: 400,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  AppColors.primaryCyan.withOpacity(0.15),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
