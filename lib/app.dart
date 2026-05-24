import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'core/constants/app_constants.dart';
import 'providers/favorites_provider.dart';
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
import 'models/destination_model.dart';
import 'models/message_model.dart';

class TravenorApp extends StatelessWidget {
  const TravenorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => FavoritesProvider()),
      ],
      child: MaterialApp(
        title: AppConstants.appName,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        initialRoute: AppConstants.routeSplash,
        onGenerateRoute: (settings) {
          switch (settings.name) {
            case AppConstants.routeSplash:
              return _buildRoute(const SplashScreen(), settings);
            case AppConstants.routeOnboarding:
              return _buildRoute(const OnboardingScreen(), settings);
            case AppConstants.routeSignIn:
              return _buildRoute(const SignInScreen(), settings);
            case AppConstants.routeSignUp:
              return _buildRoute(const SignUpScreen(), settings);
            case AppConstants.routeForgotPassword:
              return _buildRoute(const ForgotPasswordScreen(), settings);
            case AppConstants.routeOtp:
              final email = settings.arguments as String? ?? '';
              return _buildRoute(OtpScreen(email: email), settings);
            case AppConstants.routeMain:
              return _buildRoute(const MainWrapper(), settings);
            case AppConstants.routeDetails:
              final dest = settings.arguments as DestinationModel;
              return _buildRoute(DetailsScreen(destination: dest), settings);
            case AppConstants.routeMapView:
              final dest = settings.arguments as DestinationModel;
              return _buildRoute(MapViewScreen(destination: dest), settings);
            case AppConstants.routeExplore:
              return _buildRoute(const ExploreScreen(), settings);
            case AppConstants.routeChatRoom:
              final msg = settings.arguments as MessageModel;
              return _buildRoute(ChatRoomScreen(message: msg), settings);
            case AppConstants.routeEditProfile:
              return _buildRoute(const EditProfileScreen(), settings);
            case AppConstants.routeFavorites:
              return _buildRoute(const FavoritesScreen(), settings);
            case AppConstants.routeNotifications:
              return _buildRoute(const NotificationScreen(), settings);
            default:
              return _buildRoute(const SplashScreen(), settings);
          }
        },
      ),
    );
  }

  PageRoute _buildRoute(Widget page, RouteSettings settings) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (_, animation, __, child) {
        return FadeTransition(
          opacity: CurvedAnimation(parent: animation, curve: Curves.easeInOut),
          child: child,
        );
      },
      transitionDuration: const Duration(milliseconds: 300),
    );
  }
}
