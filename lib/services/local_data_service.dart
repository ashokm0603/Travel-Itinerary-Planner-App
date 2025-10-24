import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/item.dart';

class LocalDataService {
  Future<List<Item>> loadItemsFromAssets({
    String path = 'assets/data/sample_data.json',
  }) async {
    final raw = await rootBundle.loadString(path);
    final data = json.decode(raw) as List<dynamic>;
    return data.map((e) => Item.fromJson(e as Map<String, dynamic>)).toList();
  }
}
