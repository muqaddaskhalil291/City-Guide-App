<<<<<<< HEAD
# 🌆 City Guide Mobile App

A beautiful, modern Flutter application with stunning authentication UI inspired by contemporary design trends.

## ✨ Features

### 🔐 Authentication Screens
- **Login Page** - Beautiful split-screen design with cyan gradient
- **Sign Up Page** - Complete registration with profile picture upload
- **Forgot Password Page** - Password reset functionality with email verification

### 🎨 Design Highlights
- Dark blue gradient background with cyan accents
- Animated transitions and glowing effects
- Split-screen responsive layout
- Professional form validations
- Custom widgets for consistency
- Smooth animations throughout

## 📁 Project Structure

```
lib/
├── main.dart                    # App entry point
├── app_routes.dart             # Navigation & routing
├── screens/
│   ├── login_page.dart         # Login screen
│   ├── signup_page.dart        # Sign up screen
│   └── forgot_password_page.dart # Password reset screen
├── widgets/
│   ├── custom_text_field.dart  # Reusable text input
│   └── custom_button.dart      # Reusable buttons
├── utils/
│   ├── colors.dart             # App color palette
│   ├── validators.dart         # Form validations
│   └── constants.dart          # App constants
└── services/
    └── auth_service.dart       # Authentication logic (ready for backend)
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.0.0 or higher)
- Dart SDK
- Android Studio / VS Code
- Android/iOS device or emulator

### Installation Steps

1. **Install Flutter**
   ```bash
   # Visit https://flutter.dev/docs/get-started/install
   flutter --version  # Verify installation
   ```

2. **Clone/Download Project**
   - Copy all files from `/home/claude/lib/` to your project's `lib/` folder
   - Copy `pubspec.yaml` to your project root

3. **Install Dependencies**
   ```bash
   flutter pub get
   ```

4. **Run the App**
   ```bash
   flutter run
   ```

## 📱 Screens Overview

### 1. Login Page (`lib/screens/login_page.dart`)
**Features:**
- Email and password fields with validation
- Animated welcome section
- "Forgot Password?" link
- "Don't have an account? Sign Up" link
- Glowing button effects
- Split-screen responsive design

**Fields:**
- Email (validated)
- Password (obscured with toggle visibility)

### 2. Sign Up Page (`lib/screens/signup_page.dart`)
**Features:**
- Full registration form
- Profile picture upload from gallery
- Terms & Conditions checkbox with dialog
- Complete form validation
- Animated transitions

**Fields:**
- Full Name (min 3 characters, letters only)
- Email (valid email format)
- Password (min 6 chars, 1 uppercase, 1 number)
- Confirm Password (must match)
- Profile Picture (optional, from gallery)
- Terms & Conditions checkbox (required)

### 3. Forgot Password Page (`lib/screens/forgot_password_page.dart`)
**Features:**
- Email input for password reset
- Success screen after submission
- Resend email functionality
- Back navigation

**Fields:**
- Email (validated)

## 🎨 Color Scheme

The app uses a beautiful dark theme with cyan accents:

- **Primary Dark:** `#0a1128`
- **Primary Navy:** `#1a2332`
- **Primary Cyan:** `#00d4ff`
- **Primary Teal:** `#00bcd4`
- **Accent Blue:** `#2196F3`
- **Text White:** `#FFFFFF`
- **Text Grey:** `#B0B0B0`

All colors are defined in `lib/utils/colors.dart`

## ✅ Form Validations

All validations are in `lib/utils/validators.dart`:

### Email Validation
- Required field
- Must match email format (example@domain.com)

### Password Validation
- Required field
- Minimum 6 characters
- At least 1 uppercase letter
- At least 1 number

### Name Validation
- Required field
- Minimum 3 characters
- Only letters and spaces allowed

### Confirm Password
- Must match the password field

## 🔄 Navigation

All routes are managed in `lib/app_routes.dart`:

```dart
// Navigate to Login
AppRoutes.navigateToLogin(context);

// Navigate to Sign Up
AppRoutes.navigateToSignUp(context);

// Navigate to Forgot Password
AppRoutes.navigateToForgotPassword(context);

// Go Back
AppRoutes.popRoute(context);
```

### Available Routes:
- `/login` - Login page (initial route)
- `/signup` - Sign up page
- `/forgot-password` - Forgot password page

## 🔌 Backend Integration

The `AuthService` in `lib/services/auth_service.dart` is ready for backend integration.

### Current Implementation (Frontend Only)
- Mock user storage in memory
- Simulated API delays (2 seconds)
- Local validation

### To Connect Backend:
Replace the methods in `auth_service.dart` with actual API calls:

```dart
Future<Map<String, dynamic>> login(String email, String password) async {
  // Replace with your API call
  final response = await http.post(
    Uri.parse('YOUR_API_URL/login'),
    body: {'email': email, 'password': password},
  );
  
  // Handle response
  return jsonDecode(response.body);
}
```

## 🎯 Custom Widgets

### CustomTextField
Reusable text input field with:
- Label and hint text
- Icon support
- Password visibility toggle
- Focus animations
- Validation support
- Glowing border effect

**Usage:**
```dart
CustomTextField(
  controller: _emailController,
  hintText: 'Email',
  icon: Icons.email_outlined,
  keyboardType: TextInputType.emailAddress,
  validator: Validators.validateEmail,
)
```

### CustomButton
Animated button with:
- Gradient background
- Glowing shadow effect
- Loading state
- Press animation
- Optional icon

**Usage:**
```dart
CustomButton(
  text: 'Login',
  onPressed: _handleLogin,
  isLoading: _isLoading,
  icon: Icons.login,
)
```

## 📦 Dependencies

Add these to your `pubspec.yaml`:

```yaml
dependencies:
  flutter:
    sdk: flutter
  image_picker: ^1.0.4  # For profile picture upload
  cupertino_icons: ^1.0.2
```

## 🛠️ Customization

### Changing Colors
Edit `lib/utils/colors.dart` to modify the color scheme:
```dart
static const Color primaryCyan = Color(0xFF00d4ff);
```

### Modifying Animations
Adjust animation durations in `lib/utils/constants.dart`:
```dart
static const Duration mediumAnimation = Duration(milliseconds: 500);
```

### Adding New Validators
Add custom validators in `lib/utils/validators.dart`:
```dart
static String? validatePhone(String? value) {
  // Your validation logic
}
```

## 🐛 Troubleshooting

### Image Picker Not Working
Add permissions to your app:

**Android** (`android/app/src/main/AndroidManifest.xml`):
```xml
<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE"/>
<uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE"/>
<uses-permission android:name="android.permission.CAMERA"/>
```

**iOS** (`ios/Runner/Info.plist`):
```xml
<key>NSPhotoLibraryUsageDescription</key>
<string>We need access to your photo library to upload profile picture</string>
<key>NSCameraUsageDescription</key>
<string>We need access to your camera to take profile picture</string>
```

### Dependencies Issues
```bash
flutter clean
flutter pub get
flutter run
```

## 📝 Next Steps

1. **Backend Integration**
   - Connect to your API
   - Implement JWT tokens
   - Add session management

2. **Additional Screens**
   - Home/Dashboard
   - Profile page
   - Settings
   - City exploration features

3. **Features to Add**
   - Social login (Google, Facebook)
   - Email verification
   - Remember me functionality
   - Biometric authentication

## 🎉 Credits

Designed with inspiration from modern UI/UX trends and the login animation video.

## 📄 File Locations Summary

Copy these files to your Flutter project:

1. **Main Files:**
   - `main.dart` → `lib/main.dart`
   - `app_routes.dart` → `lib/app_routes.dart`
   - `pubspec.yaml` → Project root

2. **Screens:**
   - `login_page.dart` → `lib/screens/login_page.dart`
   - `signup_page.dart` → `lib/screens/signup_page.dart`
   - `forgot_password_page.dart` → `lib/screens/forgot_password_page.dart`

3. **Widgets:**
   - `custom_text_field.dart` → `lib/widgets/custom_text_field.dart`
   - `custom_button.dart` → `lib/widgets/custom_button.dart`

4. **Utils:**
   - `colors.dart` → `lib/utils/colors.dart`
   - `validators.dart` → `lib/utils/validators.dart`
   - `constants.dart` → `lib/utils/constants.dart`

5. **Services:**
   - `auth_service.dart` → `lib/services/auth_service.dart`

---

**Happy Coding! 🚀**
=======
# City-Guide-App
A cross-platform City Guide mobile application that helps users explore cities, discover tourist attractions, restaurants, hotels, and events. Features include user authentication, interactive maps, search and filters, favorites, reviews and ratings, and an admin dashboard. Built with Flutter and Firebase.
>>>>>>> e441d5893a03e1f41b157dd3f343fcae010be49a
