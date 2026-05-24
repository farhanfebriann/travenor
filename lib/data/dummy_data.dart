import 'models/destination_model.dart';
import 'models/message_model.dart';
import 'models/schedule_model.dart';
import 'models/notification_model.dart';

class DummyData {
  DummyData._();

  // ──────────────────────────────────────────────────────────────────
  // Destinations
  // ──────────────────────────────────────────────────────────────────
  static const List<DestinationModel> destinations = [
    DestinationModel(
      id: 'dest_001',
      name: 'Niladri Reservoir',
      location: 'Tekergat, Sunamganj',
      rating: 4.7,
      reviewCount: 1284,
      price: 59,
      distance: '3.2 km',
      imageUrl:
          'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=800&q=80',
      description:
          'Niladri Reservoir is a breathtaking hidden gem nestled in the lush green hills of Tekergat, Sunamganj. Often called the "Nila Neer" or Blue Water of Bangladesh, this stunning lake offers crystal-clear turquoise waters that perfectly mirror the surrounding limestone hills and sky. A paradise for nature lovers, hikers, and photographers alike.',
      galleryImages: [
        'https://images.unsplash.com/photo-1439405326854-014607f694d7?w=400&q=80',
        'https://images.unsplash.com/photo-1501854140801-50d01698950b?w=400&q=80',
        'https://images.unsplash.com/photo-1571003123894-1f0594d2b5d9?w=400&q=80',
      ],
      category: 'Lakes',
    ),
    DestinationModel(
      id: 'dest_002',
      name: 'Gunung Slamet Summit',
      location: 'Jawa Tengah',
      rating: 4.9,
      reviewCount: 2156,
      price: 35,
      distance: '5.8 km',
      imageUrl:
          'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?w=800&q=80',
      description:
          'Experience the ultimate hiking adventure to the highest peak in Central Java. Gunung Slamet stands at 3,428 meters above sea level, offering hikers an extraordinary journey through dense rainforests, volcanic landscapes, and a breathtaking sunrise view that stretches across the entire Javanese horizon.',
      galleryImages: [
        'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=400&q=80',
        'https://images.unsplash.com/photo-1519681393784-d120267933ba?w=400&q=80',
        'https://images.unsplash.com/photo-1483728642387-6c3bdd6c93e5?w=400&q=80',
      ],
      category: 'Mountains',
    ),
    DestinationModel(
      id: 'dest_003',
      name: 'Santorini Island',
      location: 'Greece',
      rating: 4.8,
      reviewCount: 9823,
      price: 820,
      distance: '12.1 km',
      imageUrl:
          'https://images.unsplash.com/photo-1533105079780-92b9be482077?w=800&q=80',
      description:
          'Santorini is the crown jewel of the Aegean Sea — a crescent-shaped volcanic island that captures the essence of Greek beauty. With its iconic white-washed buildings, blue-domed churches, dramatic cliffs, and legendary sunsets over Oia, Santorini is a timeless destination that feels like stepping into a postcard.',
      galleryImages: [
        'https://images.unsplash.com/photo-1570077188670-e3a8d69ac5ff?w=400&q=80',
        'https://images.unsplash.com/photo-1601581975053-7c07c3e6f6d4?w=400&q=80',
        'https://images.unsplash.com/photo-1555993539-1732b0258235?w=400&q=80',
      ],
      category: 'Islands',
    ),
    DestinationModel(
      id: 'dest_004',
      name: 'Curug Parigi',
      location: 'Bekasi',
      rating: 4.5,
      reviewCount: 634,
      price: 15,
      distance: '2.4 km',
      imageUrl:
          'https://images.unsplash.com/photo-1432405972618-c60b0225b8f9?w=800&q=80',
      description:
          'Curug Parigi is a beautiful hidden waterfall located in the heart of Bekasi. Surrounded by lush tropical greenery, the waterfall cascades down mossy rocks into a refreshing natural pool. It\'s the perfect weekend escape for city dwellers looking to reconnect with nature without traveling too far.',
      galleryImages: [
        'https://images.unsplash.com/photo-1501854140801-50d01698950b?w=400&q=80',
        'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=400&q=80',
        'https://images.unsplash.com/photo-1434832049810-9ef1a6bc26a6?w=400&q=80',
      ],
      category: 'Waterfalls',
    ),
    DestinationModel(
      id: 'dest_005',
      name: 'Raja Ampat Islands',
      location: 'Papua Barat',
      rating: 4.9,
      reviewCount: 4521,
      price: 350,
      distance: '8.3 km',
      imageUrl:
          'https://images.unsplash.com/photo-1560275619-4cc5fa59d3ae?w=800&q=80',
      description:
          'Raja Ampat is the world\'s most biodiverse marine environment, located off the tip of Indonesia\'s Bird\'s Head Peninsula. This archipelago of over 1,500 small islands offers unparalleled diving, snorkeling, and wildlife experiences amidst emerald green karst islands rising from turquoise waters.',
      galleryImages: [
        'https://images.unsplash.com/photo-1571003123894-1f0594d2b5d9?w=400&q=80',
        'https://images.unsplash.com/photo-1504701954957-2010ec3bcec1?w=400&q=80',
      ],
      category: 'Islands',
    ),
    DestinationModel(
      id: 'dest_006',
      name: 'Bromo Volcano',
      location: 'Jawa Timur',
      rating: 4.8,
      reviewCount: 3876,
      price: 45,
      distance: '6.7 km',
      imageUrl:
          'https://images.unsplash.com/photo-1580818145985-4ef0be10c04b?w=800&q=80',
      description:
          'Mount Bromo is one of Indonesia\'s most iconic active volcanoes, rising dramatically from the Sand Sea at 2,329 meters. The pre-dawn hike to the viewpoint, watching the sun rise over the smoldering crater amid swirling mist, is one of the most spectacular sights in all of Asia.',
      galleryImages: [
        'https://images.unsplash.com/photo-1519681393784-d120267933ba?w=400&q=80',
        'https://images.unsplash.com/photo-1483728642387-6c3bdd6c93e5?w=400&q=80',
      ],
      category: 'Volcanoes',
    ),
    DestinationModel(
      id: 'dest_007',
      name: 'Komodo Island',
      location: 'Nusa Tenggara',
      rating: 4.7,
      reviewCount: 2934,
      price: 120,
      distance: '9.5 km',
      imageUrl:
          'https://images.unsplash.com/photo-1555993539-1732b0258235?w=800&q=80',
      description:
          'Komodo National Park is a UNESCO World Heritage Site and home to the legendary Komodo dragon — the world\'s largest living lizard. Beyond the dragons, the park offers stunning pink sand beaches, world-class diving in crystal clear waters teeming with manta rays and colorful reef fish.',
      galleryImages: [
        'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=400&q=80',
      ],
      category: 'Wildlife',
    ),
    DestinationModel(
      id: 'dest_008',
      name: 'Lake Toba',
      location: 'Sumatera Utara',
      rating: 4.6,
      reviewCount: 1892,
      price: 80,
      distance: '4.1 km',
      imageUrl:
          'https://images.unsplash.com/photo-1439405326854-014607f694d7?w=800&q=80',
      description:
          'Lake Toba is the world\'s largest volcanic lake and one of Indonesia\'s most spectacular landscapes. Located in the highlands of North Sumatra, this vast lake — stretching 100km long — was formed by a supervolcanic eruption 74,000 years ago. Samosir Island at its center offers rich Batak culture and traditions.',
      galleryImages: [
        'https://images.unsplash.com/photo-1501854140801-50d01698950b?w=400&q=80',
      ],
      category: 'Lakes',
    ),
  ];

  // ──────────────────────────────────────────────────────────────────
  // Messages
  // ──────────────────────────────────────────────────────────────────
  static const List<MessageModel> messages = [
    MessageModel(
      id: 'msg_001',
      name: 'Sarah Johnson',
      avatarUrl: 'https://i.pravatar.cc/100?img=47',
      lastMessage: 'Are you coming to Santorini next week?',
      time: '9:41 AM',
      isOnline: true,
      unreadCount: 2,
    ),
    MessageModel(
      id: 'msg_002',
      name: 'Mike Chen',
      avatarUrl: 'https://i.pravatar.cc/100?img=12',
      lastMessage: 'The view from Gunung Slamet was incredible! 🏔️',
      time: 'Yesterday',
      isOnline: true,
      unreadCount: 0,
    ),
    MessageModel(
      id: 'msg_003',
      name: 'Aisha Rahman',
      avatarUrl: 'https://i.pravatar.cc/100?img=32',
      lastMessage: 'I booked the tickets already! So excited 🎉',
      time: 'Mon',
      isOnline: false,
      unreadCount: 1,
    ),
    MessageModel(
      id: 'msg_004',
      name: 'David Lee',
      avatarUrl: 'https://i.pravatar.cc/100?img=67',
      lastMessage: 'When does the tour start at Raja Ampat?',
      time: 'Sun',
      isOnline: false,
      unreadCount: 0,
    ),
    MessageModel(
      id: 'msg_005',
      name: 'Emma Wilson',
      avatarUrl: 'https://i.pravatar.cc/100?img=5',
      lastMessage: 'The Niladri photos you posted are stunning!',
      time: 'Sat',
      isOnline: true,
      unreadCount: 0,
    ),
    MessageModel(
      id: 'msg_006',
      name: 'Travenor Support',
      avatarUrl: 'https://i.pravatar.cc/100?img=15',
      lastMessage: 'Your booking has been confirmed. Have a great trip!',
      time: 'Fri',
      isOnline: false,
      unreadCount: 0,
    ),
  ];

  // ──────────────────────────────────────────────────────────────────
  // Chat messages for Sarah Johnson's room
  // ──────────────────────────────────────────────────────────────────
  static const List<ChatMessage> chatMessages = [
    ChatMessage(text: 'Hey! Have you decided on Santorini yet?', isMe: false, time: '9:30 AM'),
    ChatMessage(text: 'I\'m seriously considering it! The price looks amazing', isMe: true, time: '9:32 AM'),
    ChatMessage(text: 'Right?! \$820 for a week is a steal. I\'ve already booked my flights 😄', isMe: false, time: '9:33 AM'),
    ChatMessage(text: 'No way! When are you going?', isMe: true, time: '9:35 AM'),
    ChatMessage(text: 'Next Thursday! The sunsets in Oia are supposed to be absolutely magical', isMe: false, time: '9:36 AM'),
    ChatMessage(text: 'I saw your photos from last time. The white buildings against the blue sea 😍', isMe: true, time: '9:38 AM'),
    ChatMessage(text: 'Exactly! You HAVE to come. We could split the villa costs too', isMe: false, time: '9:39 AM'),
    ChatMessage(text: 'Are you coming to Santorini next week?', isMe: false, time: '9:41 AM'),
  ];

  // ──────────────────────────────────────────────────────────────────
  // Schedules
  // ──────────────────────────────────────────────────────────────────
  static const List<ScheduleModel> schedules = [
    ScheduleModel(
      id: 'sch_001',
      destination: 'Santorini Island',
      location: 'Greece',
      imageUrl: 'https://images.unsplash.com/photo-1533105079780-92b9be482077?w=400&q=80',
      date: 'May 15 - 22, 2026',
      duration: '7 Days',
      status: 'Upcoming',
      price: 820,
    ),
    ScheduleModel(
      id: 'sch_002',
      destination: 'Gunung Slamet',
      location: 'Jawa Tengah',
      imageUrl: 'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?w=400&q=80',
      date: 'May 28 - 30, 2026',
      duration: '3 Days',
      status: 'Upcoming',
      price: 35,
    ),
    ScheduleModel(
      id: 'sch_003',
      destination: 'Raja Ampat Islands',
      location: 'Papua Barat',
      imageUrl: 'https://images.unsplash.com/photo-1560275619-4cc5fa59d3ae?w=400&q=80',
      date: 'June 10 - 17, 2026',
      duration: '7 Days',
      status: 'Planning',
      price: 350,
    ),
    ScheduleModel(
      id: 'sch_004',
      destination: 'Lake Toba',
      location: 'Sumatera Utara',
      imageUrl: 'https://images.unsplash.com/photo-1439405326854-014607f694d7?w=400&q=80',
      date: 'Apr 5 - 8, 2026',
      duration: '4 Days',
      status: 'Completed',
      price: 80,
    ),
  ];

  // ──────────────────────────────────────────────────────────────────
  // Notifications
  // ──────────────────────────────────────────────────────────────────
  static const List<NotificationModel> notifications = [
    NotificationModel(
      id: 'notif_001',
      title: 'Booking Confirmed! 🎉',
      body: 'Your trip to Santorini Island has been confirmed. Get ready for an amazing adventure!',
      time: '2 min ago',
      avatarUrl: 'https://i.pravatar.cc/100?img=47',
      isRead: false,
      type: 'recent',
    ),
    NotificationModel(
      id: 'notif_002',
      title: 'Price Drop Alert 🔥',
      body: 'Gunung Slamet Summit trip price dropped from \$50 to \$35. Book now before it\'s gone!',
      time: '1 hour ago',
      avatarUrl: 'https://i.pravatar.cc/100?img=12',
      isRead: false,
      type: 'recent',
    ),
    NotificationModel(
      id: 'notif_003',
      title: 'New Review',
      body: 'Sarah Johnson left a 5-star review on your travel blog post about Niladri Reservoir.',
      time: '3 hours ago',
      avatarUrl: 'https://i.pravatar.cc/100?img=5',
      isRead: true,
      type: 'recent',
    ),
    NotificationModel(
      id: 'notif_004',
      title: 'Trip Reminder',
      body: 'Your Gunung Slamet trip starts in 3 days. Make sure you\'ve packed everything!',
      time: 'Yesterday, 9:00 AM',
      avatarUrl: 'https://i.pravatar.cc/100?img=15',
      isRead: true,
      type: 'earlier',
    ),
    NotificationModel(
      id: 'notif_005',
      title: 'New Message',
      body: 'Mike Chen sent you a message: "The view from Gunung Slamet was incredible! 🏔️"',
      time: 'Yesterday, 2:30 PM',
      avatarUrl: 'https://i.pravatar.cc/100?img=32',
      isRead: true,
      type: 'earlier',
    ),
    NotificationModel(
      id: 'notif_006',
      title: 'Special Offer',
      body: 'Exclusive 20% off on all Raja Ampat packages this weekend only.',
      time: '2 days ago',
      avatarUrl: 'https://i.pravatar.cc/100?img=67',
      isRead: true,
      type: 'earlier',
    ),
    NotificationModel(
      id: 'notif_007',
      title: 'Lake Toba Trip Completed',
      body: 'Hope you had a wonderful time at Lake Toba! Share your photos and experiences.',
      time: 'Apr 8, 2026',
      avatarUrl: 'https://i.pravatar.cc/100?img=47',
      isRead: true,
      type: 'archived',
    ),
    NotificationModel(
      id: 'notif_008',
      title: 'Welcome to Travenor!',
      body: 'Start exploring amazing destinations and create unforgettable memories.',
      time: 'Apr 1, 2026',
      avatarUrl: 'https://i.pravatar.cc/100?img=15',
      isRead: true,
      type: 'archived',
    ),
  ];
}
