import 'package:flutter/material.dart';
import '../models/item.dart';
import '../services/local_data_service.dart';

class ItemProvider extends ChangeNotifier {
  final LocalDataService _service = LocalDataService();
  List<Item> _items = [];
  bool _loading = false;

  List<Item> get items => _items;
  bool get loading => _loading;

  Future<void> loadInitialData() async {
    _loading = true;
    notifyListeners();
    try {
      _items = await _service.loadItemsFromAssets();
    } catch (e) {
      _items = [];
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Item? getById(String id) {
    try {
      return _items.firstWhere((i) => i.id == id);
    } catch (_) {
      return null;
    }
  }
}
