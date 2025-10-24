import 'package:flutter/material.dart';

import 'screens/splash_screen.dart';
import 'screens/auth_screen.dart';
import 'screens/home_screen.dart';
import 'screens/destination_list_screen.dart';
import 'screens/destination_detail_screen.dart';
import 'screens/map_screen.dart';
import 'screens/favorites_screen.dart';
import 'screens/itinerary_screen.dart';
import 'screens/search_screen.dart';
import 'screens/profile_screen.dart';

class Routes {
  static const splash = '/';
  static const auth = '/auth';
  static const home = '/home';
  static const destinationList = '/destinations';
  static const destinationDetail = '/destination-detail';
  static const map = '/map';
  static const favorites = '/favorites';
  static const itinerary = '/itinerary';
  static const search = '/search';
  static const profile = '/profile';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case auth:
        return MaterialPageRoute(builder: (_) => const AuthScreen());
      case home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case destinationList:
        final args = settings.arguments as Map<String, dynamic>?;
        return MaterialPageRoute(
            builder: (_) => DestinationListScreen(category: args?['category']));
      case destinationDetail:
        final args = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
            builder: (_) => DestinationDetailScreen(destinationId: args['id']));
      case map:
        return MaterialPageRoute(builder: (_) => const MapScreen());
      case favorites:
        return MaterialPageRoute(builder: (_) => const FavoritesScreen());
      case itinerary:
        return MaterialPageRoute(builder: (_) => const ItineraryScreen());
      case search:
        return MaterialPageRoute(builder: (_) => const SearchScreen());
      case profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
      default:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
    }
  }
}
