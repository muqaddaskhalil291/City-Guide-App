import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/custom_button.dart';
import '../../utils/colors.dart';
import '../../utils/validators.dart';
import '../../utils/constants.dart';
import '../../services/auth_service.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({Key? key}) : super(key: key);

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _authService = AuthService();
  final ImagePicker _picker = ImagePicker();

  bool _isLoading = false;
  String? _profileImagePath;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final currentUser = await _authService.getCurrentUser();
    if (currentUser != null) {
      _nameController.text = currentUser['name'] ?? '';
      _emailController.text = currentUser['email'] ?? '';
      _profileImagePath = currentUser['profilePicture'];
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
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
        setState(() {
          _profileImagePath = image.path;
        });
      }
    } catch (e) {
      AuthService.showMessage(
        context,
        'Failed to pick image',
        isError: true,
      );
    }
  }

  Future<void> _saveProfile() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      try {
        await _authService.updateProfile(
          _nameController.text.trim(),
          _profileImagePath,
        );

        setState(() => _isLoading = false);

        if (mounted) {
          AuthService.showMessage(
            context,
            'Profile updated successfully!',
            isError: false,
          );

          // Go back
          await Future.delayed(const Duration(milliseconds: 500));
          if (mounted) {
            Navigator.pop(context);
          }
        }
      } catch (e) {
        setState(() => _isLoading = false);

        if (mounted) {
          AuthService.showMessage(
            context,
            'Failed to update profile',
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
          child: Column(
            children: [
              // Header
              _buildHeader(),

              // Form
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AppConstants.largePadding),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        // Profile Picture
                        _buildProfilePicture(),

                        const SizedBox(height: 30),

                        // Name Field
                        CustomTextField(
                          controller: _nameController,
                          hintText: 'Full Name',
                          icon: Icons.person_outline,
                          validator: Validators.validateName,
                          maxLines: 1,
                        ),

                        const SizedBox(height: 20),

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

                        // Save Button
                        CustomButton(
                          text: 'Save Changes',
                          onPressed: _saveProfile,
                          isLoading: _isLoading,
                          icon: Icons.check,
                        ),

                        const SizedBox(height: 16),

                        // Cancel Button
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text(
                            'Cancel',
                            style: TextStyle(
                              color: AppColors.textGrey,
                              fontSize: AppConstants.mediumFont,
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
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(AppConstants.mediumPadding),
      child: Row(
        children: [
          // Back Button
          Container(
            decoration: BoxDecoration(
              color: AppColors.backgroundCard,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppColors.primaryCyan.withOpacity(0.2),
              ),
            ),
            child: IconButton(
              icon: const Icon(
                Icons.arrow_back_ios_new,
                color: AppColors.primaryCyan,
              ),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          const SizedBox(width: 16),

          // Title
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Edit Profile',
                style: TextStyle(
                  color: AppColors.textWhite,
                  fontSize: AppConstants.titleFont,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'Update your information',
                style: TextStyle(
                  color: AppColors.textGrey,
                  fontSize: AppConstants.smallFont,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProfilePicture() {
    return Column(
      children: [
        GestureDetector(
          onTap: _pickImage,
          child: Container(
            width: 140,
            height: 140,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.primaryCyan,
                width: 3,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primaryCyan.withOpacity(0.3),
                  blurRadius: 20,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: ClipOval(
              child: _profileImagePath != null && _profileImagePath!.isNotEmpty
                  ? (_profileImagePath!.startsWith('http')
                      ? Image.network(
                          _profileImagePath!,
                          fit: BoxFit.cover,
                        )
                      : Image.file(
                          File(_profileImagePath!),
                          fit: BoxFit.cover,
                        ))
                  : Container(
                      color: AppColors.backgroundCard,
                      child: const Icon(
                        Icons.person,
                        size: 60,
                        color: AppColors.primaryCyan,
                      ),
                    ),
            ),
          ),
        ),
        const SizedBox(height: 16),

        // Change Photo Button
        GestureDetector(
          onTap: _pickImage,
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 10,
            ),
            decoration: BoxDecoration(
              color: AppColors.primaryCyan.withOpacity(0.15),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: AppColors.primaryCyan.withOpacity(0.3),
              ),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.camera_alt,
                  color: AppColors.primaryCyan,
                  size: 18,
                ),
                SizedBox(width: 8),
                Text(
                  'Change Photo',
                  style: TextStyle(
                    color: AppColors.primaryCyan,
                    fontSize: AppConstants.smallFont,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
