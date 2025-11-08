import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/item.dart';

class StorageService {
  static const String _itemsKey = 'items';

  /// Get all items from storage
  Future<List<Item>> getItems() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final itemsJson = prefs.getString(_itemsKey);

      if (itemsJson == null || itemsJson.isEmpty) {
        return [];
      }

      final List<dynamic> decoded = json.decode(itemsJson) as List<dynamic>;
      return decoded
          .map((json) => Item.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      return [];
    }
  }

  /// Save all items to storage
  Future<bool> saveItems(List<Item> items) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final itemsJson = json.encode(
        items.map((item) => item.toJson()).toList(),
      );
      return await prefs.setString(_itemsKey, itemsJson);
    } catch (e) {
      return false;
    }
  }

  /// Clear all items from storage
  Future<bool> clearItems() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return await prefs.remove(_itemsKey);
    } catch (e) {
      return false;
    }
  }
}
