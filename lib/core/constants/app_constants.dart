class AppConstants {
  AppConstants._();

  static const String appName = 'Travenor';
  static const String splashDelay = '3';

  // Routes
  static const String routeSplash = '/';
  static const String routeOnboarding = '/onboarding';
  static const String routeSignIn = '/sign-in';
  static const String routeSignUp = '/sign-up';
  static const String routeForgotPassword = '/forgot-password';
  static const String routeOtp = '/otp';
  static const String routeMain = '/main';
  static const String routeDetails = '/details';
  static const String routeMapView = '/map-view';
  static const String routeExplore = '/explore';
  static const String routeChatRoom = '/chat-room';
  static const String routeEditProfile = '/edit-profile';
  static const String routeFavorites = '/favorites';
  static const String routeNotifications = '/notifications';

  // Onboarding
  static const List<Map<String, String>> onboardingData = [
    {
      'title': 'Explore the\nWorld\'s Best',
      'subtitle':
          'Discover amazing destinations, hidden gems, and breathtaking views around the world.',
      'image':
          'https://images.unsplash.com/photo-1469474968028-56623f02e42e?w=600',
    },
    {
      'title': 'Plan Your\nPerfect Trip',
      'subtitle':
          'Organize your travel schedule, book experiences, and make every moment count.',
      'image':
          'https://images.unsplash.com/photo-1488646953014-85cb44e25828?w=600',
    },
    {
      'title': 'Travel with\nConfidence',
      'subtitle':
          'Connect with fellow travelers, share experiences, and create unforgettable memories.',
      'image':
          'https://images.unsplash.com/photo-1501785888041-af3ef285b470?w=600',
    },
  ];

  // Avatar image URLs for home cards
  static const List<String> avatarUrls = [
    'https://i.pravatar.cc/100?img=1',
    'https://i.pravatar.cc/100?img=2',
    'https://i.pravatar.cc/100?img=3',
  ];
}
