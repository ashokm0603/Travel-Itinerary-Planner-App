import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppState extends ChangeNotifier {
  bool _isDarkMode = false;
  bool get isDarkMode => _isDarkMode;

  AppState() {
    _loadThemePreference(); // Load theme on startup
  }

  // --- Load saved theme preference ---
  Future<void> _loadThemePreference() async {
    final prefs = await SharedPreferences.getInstance();
    _isDarkMode = prefs.getBool('isDarkMode') ?? false;
    notifyListeners();
  }

  // --- Toggle and save theme preference ---
  Future<void> toggleDarkMode() async {
    _isDarkMode = !_isDarkMode;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDarkMode', _isDarkMode);
  }

  // --- Favorites Management ---
  final List<String> _favorites = [];
  List<String> get favorites => List.unmodifiable(_favorites);

  void toggleFavorite(String id) {
    if (_favorites.contains(id)) {
      _favorites.remove(id);
    } else {
      _favorites.add(id);
    }
    notifyListeners();
  }

  // --- Itinerary Management ---
  final List<ItineraryItem> _itinerary = [];
  List<ItineraryItem> get itinerary => List.unmodifiable(_itinerary);

  void addToItinerary(ItineraryItem item) {
    _itinerary.add(item);
    notifyListeners();
  }

  void removeFromItinerary(ItineraryItem item) {
    _itinerary.remove(item);
    notifyListeners();
  }
}

class ItineraryItem {
  final String id;
  final String title;
  final DateTime date;
  final String note;

  ItineraryItem({
    required this.id,
    required this.title,
    required this.date,
    this.note = '',
  });
}
