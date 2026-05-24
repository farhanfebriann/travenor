import 'package:flutter/material.dart';
import 'config/app_constants.dart';
import 'models/destination_model.dart';
import 'models/message_model.dart';
import 'screens/splash/splash_screen.dart';
import 'screens/onboarding/onboarding_screen.dart';
import 'screens/auth/sign_in_screen.dart';
import 'screens/auth/sign_up_screen.dart';
import 'screens/auth/forgot_password_screen.dart';
import 'screens/auth/otp_screen.dart';
import 'screens/main_wrapper/main_wrapper.dart';
import 'screens/details/details_screen.dart';
import 'screens/details/map_view_screen.dart';
import 'screens/explore/explore_screen.dart';
import 'screens/messages/chat_room_screen.dart';
import 'screens/profile/edit_profile_screen.dart';
import 'screens/profile/favorites_screen.dart';
import 'screens/profile/notification_screen.dart';
import 'screens/profile/settings_screen.dart';
import 'screens/profile/help_support_screen.dart';
import 'screens/add_travel/add_travel_screen.dart';
import 'screens/search/search_screen.dart';

class AppRoutes {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppConstants.routeSplash:
        return _fade(const SplashScreen(), settings);
      case AppConstants.routeOnboarding:
        return _fade(const OnboardingScreen(), settings);
      case AppConstants.routeSignIn:
        return _fade(const SignInScreen(), settings);
      case AppConstants.routeSignUp:
        return _fade(const SignUpScreen(), settings);
      case AppConstants.routeForgotPassword:
        return _fade(const ForgotPasswordScreen(), settings);
      case AppConstants.routeOtp:
        final email = settings.arguments as String? ?? '';
        return _fade(OtpScreen(email: email), settings);
      case AppConstants.routeMain:
        return _fade(const MainWrapper(), settings);
      case AppConstants.routeDetails:
        final dest = settings.arguments as DestinationModel;
        return _fade(DetailsScreen(destination: dest), settings);
      case AppConstants.routeMapView:
        final dest = settings.arguments as DestinationModel;
        return _fade(MapViewScreen(destination: dest), settings);
      case AppConstants.routeExplore:
        return _fade(const ExploreScreen(), settings);
      case AppConstants.routeChatRoom:
        final msg = settings.arguments as MessageModel;
        return _fade(ChatRoomScreen(message: msg), settings);
      case AppConstants.routeEditProfile:
        return _fade(const EditProfileScreen(), settings);
      case AppConstants.routeFavorites:
        return _fade(const FavoritesScreen(), settings);
      case AppConstants.routeNotifications:
        return _fade(const NotificationScreen(), settings);
      case AppConstants.routeSearch:
        return _fade(const SearchScreen(), settings);
      case AppConstants.routeAddTravel:
        return _fade(const AddTravelScreen(), settings);
      case AppConstants.routeSettings:
        return _fade(const SettingsScreen(), settings);
      case AppConstants.routeHelpSupport:
        return _fade(const HelpSupportScreen(), settings);
      default:
        return _fade(const SplashScreen(), settings);
    }
  }

  static PageRoute _fade(Widget page, RouteSettings settings) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (_, animation, __, child) => FadeTransition(
        opacity: CurvedAnimation(parent: animation, curve: Curves.easeInOut),
        child: child,
      ),
      transitionDuration: const Duration(milliseconds: 300),
    );
  }
}
