import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'dart:typed_data'; // Bytes ke liye zaroori hai
import 'package:image_picker/image_picker.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/custom_button.dart';
import '../../utils/colors.dart';
import '../../utils/validators.dart';
import '../../utils/constants.dart';
import '../../app_routes.dart';
import '../../services/auth_service.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({Key? key}) : super(key: key);

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _authService = AuthService();
  final ImagePicker _picker = ImagePicker();

  bool _isLoading = false;
  bool _agreeToTerms = false;

  // Bytes store karne ke liye variable
  Uint8List? _webImage;
  File? _mobileImage;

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
      begin: const Offset(0.5, 0.0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic,
    ));

    _animationController.forward();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 800,
        maxHeight: 800,
        imageQuality: 85,
      );

      if (image != null) {
        if (kIsWeb) {
          // Web ke liye bytes read karein
          final bytes = await image.readAsBytes();
          setState(() {
            _webImage = bytes;
          });
        } else {
          // Mobile ke liye File use karein
          setState(() {
            _mobileImage = File(image.path);
          });
        }
      }
    } catch (e) {
      AuthService.showMessage(
        context,
        'Failed to pick image',
        isError: true,
      );
    }
  }

  Future<void> _handleSignUp() async {
    if (!_agreeToTerms) {
      AuthService.showMessage(context, 'Please agree to Terms and Conditions',
          isError: true);
      return;
    }

    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      try {
        final user = await _authService.signUp(
          _nameController.text.trim(),
          _emailController.text.trim(),
          _passwordController.text.trim(),
        );

        setState(() => _isLoading = false);

        if (mounted && user != null) {
          AuthService.showMessage(context, 'Account created successfully',
              isError: false);
          await Future.delayed(const Duration(seconds: 1));
          AppRoutes.navigateToHome(context);
        }
      } catch (e) {
        setState(() => _isLoading = false);
        if (mounted)
          AuthService.showMessage(context, "Sign up failed", isError: true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isDesktop = size.width > 900;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.primaryGradient),
        child: Stack(
          children: [
            _buildBackgroundCircles(),
            SafeArea(
                child:
                    isDesktop ? _buildDesktopLayout() : _buildMobileLayout()),
          ],
        ),
      ),
    );
  }

  Widget _buildDesktopLayout() => Row(children: [
        Expanded(flex: 5, child: _buildWelcomeSection()),
        Expanded(flex: 5, child: _buildSignUpForm()),
      ]);

  Widget _buildMobileLayout() => SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.largePadding),
          child: Column(children: [
            const SizedBox(height: 20),
            _buildWelcomeSection(),
            const SizedBox(height: 20),
            _buildSignUpForm(),
          ]),
        ),
      );

  Widget _buildSignUpForm() {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: Container(
          padding: const EdgeInsets.all(AppConstants.extraLargePadding),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 450),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Sign Up',
                      style: TextStyle(
                          color: AppColors.textWhite,
                          fontSize: AppConstants.headerFont,
                          fontWeight: FontWeight.bold)),
                  const SizedBox(height: 30),
                  Center(child: _buildProfilePicture()),
                  const SizedBox(height: 30),
                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        CustomTextField(
                            controller: _nameController,
                            hintText: 'Full Name',
                            icon: Icons.person_outline,
                            validator: Validators.validateName,
                            maxLines: 1),
                        const SizedBox(height: 20),
                        CustomTextField(
                            controller: _emailController,
                            hintText: 'Email',
                            icon: Icons.email_outlined,
                            validator: Validators.validateEmail,
                            maxLines: 1),
                        const SizedBox(height: 20),
                        CustomTextField(
                            controller: _passwordController,
                            hintText: 'Password',
                            icon: Icons.lock_outline,
                            isPassword: true,
                            validator: Validators.validatePassword,
                            maxLines: 1),
                        const SizedBox(height: 20),
                        CustomTextField(
                          controller: _confirmPasswordController,
                          hintText: 'Confirm Password',
                          icon: Icons.lock_outline,
                          isPassword: true,
                          validator: (v) => Validators.validateConfirmPassword(
                              v, _passwordController.text),
                          maxLines: 1,
                        ),
                        const SizedBox(height: 20),
                        _buildTermsCheckbox(),
                        const SizedBox(height: 30),
                        CustomButton(
                            text: 'Sign Up',
                            onPressed: _handleSignUp,
                            isLoading: _isLoading,
                            icon: Icons.person_add),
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

  Widget _buildProfilePicture() {
    return GestureDetector(
      onTap: _pickImage,
      child: Container(
        width: 120,
        height: 120,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.primaryCyan, width: 3),
        ),
        child: ClipOval(
          child: _getProfileImageWidget(),
        ),
      ),
    );
  }

  // Ye function decide karega ke konsi image dikhani hai
  Widget _getProfileImageWidget() {
    if (kIsWeb && _webImage != null) {
      return Image.memory(_webImage!, fit: BoxFit.cover);
    } else if (!kIsWeb && _mobileImage != null) {
      return Image.file(_mobileImage!, fit: BoxFit.cover);
    } else {
      return Container(
        color: AppColors.backgroundCard,
        child: const Icon(Icons.add_a_photo,
            color: AppColors.primaryCyan, size: 40),
      );
    }
  }

  // --- Background Widgets (Same as before) ---
  Widget _buildTermsCheckbox() => Row(children: [
        Checkbox(
            value: _agreeToTerms,
            onChanged: (v) => setState(() => _agreeToTerms = v!)),
        const Text("I agree to terms", style: TextStyle(color: Colors.white70))
      ]);

  Widget _buildWelcomeSection() => Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.location_city,
              size: 80, color: AppColors.primaryCyan),
          const Text('WELCOME!',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 40,
                  fontWeight: FontWeight.bold)),
        ],
      );

  Widget _buildBackgroundCircles() => Container(); // Simplified for now
}
