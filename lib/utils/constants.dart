class AppConstants {
  // App Information
  static const String appName = 'City Guide';
  static const String appVersion = '1.0.0';
  
  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 300);
  static const Duration mediumAnimation = Duration(milliseconds: 500);
  static const Duration longAnimation = Duration(milliseconds: 800);
  
  // Border Radius
  static const double smallRadius = 8.0;
  static const double mediumRadius = 12.0;
  static const double largeRadius = 20.0;
  static const double extraLargeRadius = 30.0;
  
  // Padding
  static const double smallPadding = 8.0;
  static const double mediumPadding = 16.0;
  static const double largePadding = 24.0;
  static const double extraLargePadding = 32.0;
  
  // Icon Sizes
  static const double smallIcon = 20.0;
  static const double mediumIcon = 24.0;
  static const double largeIcon = 32.0;
  
  // Font Sizes
  static const double smallFont = 12.0;
  static const double mediumFont = 14.0;
  static const double largeFont = 16.0;
  static const double extraLargeFont = 20.0;
  static const double titleFont = 28.0;
  static const double headerFont = 36.0;
  
  // Terms and Conditions
  static const String termsAndConditions = '''
By signing up, you agree to our Terms and Conditions and Privacy Policy.

Terms of Service:
1. You must be at least 13 years old to use this service.
2. You are responsible for maintaining the confidentiality of your account.
3. You agree not to misuse the City Guide services.
4. We reserve the right to terminate accounts that violate our policies.

Privacy Policy:
- We collect and protect your personal information.
- Your data will not be shared with third parties without consent.
- We use industry-standard security measures.

For full terms, visit: www.cityguide.com/terms
''';
  
  // Error Messages
  static const String networkError = 'Network error. Please check your connection.';
  static const String serverError = 'Server error. Please try again later.';
  static const String unknownError = 'An unknown error occurred.';
  
  // Success Messages
  static const String loginSuccess = 'Login successful!';
  static const String signupSuccess = 'Account created successfully!';
  static const String passwordResetSuccess = 'Password reset link sent to your email.';
}
