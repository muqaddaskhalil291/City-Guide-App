import 'package:flutter/material.dart';
import 'models/attraction_model.dart';
import 'screens/splash/splash_screen.dart';
import 'screens/auth/login_page.dart';
import 'screens/auth/signup_page.dart';
import 'screens/auth/forgot_password_page.dart';
import 'screens/home/home_page.dart';
import 'screens/home/city_selection_page.dart';
import 'screens/attractions/attractions_list_page.dart';
import 'screens/attractions/attraction_detail_page.dart';
import 'screens/attractions/add_review_page.dart';
import 'screens/profile/profile_page.dart';
import 'screens/profile/edit_profile_page.dart';
import 'screens/profile/favorites_page.dart';
import 'screens/profile/settings_page.dart';
import 'screens/search/search_page.dart';
import 'screens/maps/map_view_page.dart';
import 'screens/admin/admin_login_page.dart';
import 'screens/admin/admin_dashboard_page.dart';
import 'screens/admin/manage_attractions_page.dart';
import 'screens/admin/manage_reviews_page.dart';

class AppRoutes {
  // Route Names
  static const String splash = '/';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String forgotPassword = '/forgot-password';
  static const String home = '/home';
  static const String citySelection = '/city-selection';
  static const String attractionsList = '/attractions-list';
  static const String attractionDetail = '/attraction-detail';
  static const String addReview = '/add-review';
  static const String profile = '/profile';
  static const String editProfile = '/edit-profile';
  static const String favorites = '/favorites';
  static const String settings = '/settings';
  static const String search = '/search';
  static const String mapView = '/map-view';
  
  // Admin Routes
  static const String adminLogin = '/admin-login';
  static const String adminDashboard = '/admin-dashboard';
  static const String adminAttractions = '/admin-attractions';
  static const String adminReviews = '/admin-reviews';
  static const String adminUsers = '/admin-users';
  static const String adminCities = '/admin-cities';
  static const String adminAddAttraction = '/admin-add-attraction';
  
  // Initial Route
  static const String initialRoute = splash;
  
  // Route Generator
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return _buildRoute(const SplashScreen());
        
      case login:
        return _buildRoute(const LoginPage());
        
      case AppRoutes.signup:
        return _buildRoute(const SignUpPage());
        
      case forgotPassword:
        return _buildRoute(const ForgotPasswordPage());
        
      case home:
        return _buildRoute(const HomePage());
        
      case citySelection:
        return _buildRoute(const CitySelectionPage());
        
      case attractionsList:
        final cityId = settings.arguments as String?;
        if (cityId == null) {
          return _buildRoute(
            const Scaffold(
              body: Center(
                child: Text('City ID not provided'),
              ),
            ),
          );
        }
        return _buildRoute(AttractionsListPage(cityId: cityId));
        
      case attractionDetail:
        final attractionId = settings.arguments as String?;
        if (attractionId == null) {
          return _buildRoute(
            const Scaffold(
              body: Center(
                child: Text('Attraction ID not provided'),
              ),
            ),
          );
        }
        return _buildRoute(AttractionDetailPage(attractionId: attractionId));
        
      case addReview:
        final attractionId = settings.arguments as String?;
        if (attractionId == null) {
          return _buildRoute(
            const Scaffold(
              body: Center(
                child: Text('Attraction ID not provided'),
              ),
            ),
          );
        }
        return _buildRoute(AddReviewPage(attractionId: attractionId));
        
      case profile:
        return _buildRoute(const ProfilePage());
        
      case editProfile:
        return _buildRoute(const EditProfilePage());
        
      case favorites:
        return _buildRoute(const FavoritesPage());
        
      case AppRoutes.settings:
        return _buildRoute(const SettingsPage());
        
      case search:
        return _buildRoute(const SearchPage());
        
      case mapView:
        final attraction = settings.arguments as Attraction?;
        return _buildRoute(MapViewPage(attraction: attraction));
        
      // Admin Routes
      case adminLogin:
        return _buildRoute(const AdminLoginPage());
        
      case adminDashboard:
        return _buildRoute(const AdminDashboardPage());
        
      case adminAttractions:
        return _buildRoute(const ManageAttractionsPage());
        
      case adminReviews:
        return _buildRoute(const ManageReviewsPage());
        
      case adminUsers:
        return _buildRoute(
          const Scaffold(
            body: Center(
              child: Text('Manage Users - Coming Soon'),
            ),
          ),
        );
        
      case adminCities:
        return _buildRoute(
          const Scaffold(
            body: Center(
              child: Text('Manage Cities - Coming Soon'),
            ),
          ),
        );
        
      case adminAddAttraction:
        return _buildRoute(
          const Scaffold(
            body: Center(
              child: Text('Add Attraction - Coming Soon'),
            ),
          ),
        );
        
      default:
        return _buildRoute(
          Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
  
  // Build Route with Custom Transition
  static PageRoute _buildRoute(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        // Slide and Fade Transition
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        const curve = Curves.easeInOutCubic;
        
        var tween = Tween(begin: begin, end: end).chain(
          CurveTween(curve: curve),
        );
        var offsetAnimation = animation.drive(tween);
        
        var fadeTween = Tween<double>(begin: 0.0, end: 1.0);
        var fadeAnimation = animation.drive(fadeTween);
        
        return SlideTransition(
          position: offsetAnimation,
          child: FadeTransition(
            opacity: fadeAnimation,
            child: child,
          ),
        );
      },
      transitionDuration: const Duration(milliseconds: 400),
    );
  }
  
  // Navigation Helper Methods
  static void navigateToLogin(BuildContext context) {
    Navigator.pushReplacementNamed(context, login);
  }
  
  static void navigateToSignUp(BuildContext context) {
    Navigator.pushReplacementNamed(context, signup);
  }
  
  static void navigateToForgotPassword(BuildContext context) {
    Navigator.pushNamed(context, forgotPassword);
  }
  
  static void navigateToHome(BuildContext context) {
    Navigator.pushReplacementNamed(context, home);
  }
  
  static void navigateToCitySelection(BuildContext context) {
    Navigator.pushNamed(context, citySelection);
  }
  
  static void navigateToAttractionsList(BuildContext context, String cityId) {
    Navigator.pushNamed(context, attractionsList, arguments: cityId);
  }
  
  static void navigateToAttractionDetail(BuildContext context, String attractionId) {
    Navigator.pushNamed(context, attractionDetail, arguments: attractionId);
  }
  
  static void navigateToAddReview(BuildContext context, String attractionId) {
    Navigator.pushNamed(context, addReview, arguments: attractionId);
  }
  
  static void navigateToProfile(BuildContext context) {
    Navigator.pushNamed(context, profile);
  }
  
  static void navigateToEditProfile(BuildContext context) {
    Navigator.pushNamed(context, editProfile);
  }
  
  static void navigateToFavorites(BuildContext context) {
    Navigator.pushNamed(context, favorites);
  }
  
  static void navigateToSettings(BuildContext context) {
    Navigator.pushNamed(context, settings);
  }
  
  static void navigateToSearch(BuildContext context) {
    Navigator.pushNamed(context, search);
  }
  
  static void popRoute(BuildContext context) {
    Navigator.pop(context);
  }
}
