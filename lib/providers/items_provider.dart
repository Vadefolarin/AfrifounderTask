import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/item.dart';
import '../services/storage_service.dart';

class ItemsNotifier extends StateNotifier<List<Item>> {
  ItemsNotifier(this._storageService) : super([]) {
    loadItems();
  }

  final StorageService _storageService;

  Future<void> loadItems() async {
    final items = await _storageService.getItems();
    state = items;
  }

  Future<void> addItem(Item item) async {
    final updatedItems = [item, ...state];
    state = updatedItems;
    await _storageService.saveItems(updatedItems);
  }

  Future<void> updateItem(Item updatedItem) async {
    final updatedItems = state.map((item) {
      return item.id == updatedItem.id ? updatedItem : item;
    }).toList();
    state = updatedItems;
    await _storageService.saveItems(updatedItems);
  }

  Future<void> deleteItem(String itemId) async {
    final updatedItems = state.where((item) => item.id != itemId).toList();
    state = updatedItems;
    await _storageService.saveItems(updatedItems);
  }

  Future<void> clearAllItems() async {
    state = [];
    await _storageService.clearItems();
  }
}

/// Storage service provider
final storageServiceProvider = Provider<StorageService>((ref) {
  return StorageService();
});

/// Items provider
final itemsProvider = StateNotifierProvider<ItemsNotifier, List<Item>>((ref) {
  final storageService = ref.watch(storageServiceProvider);
  return ItemsNotifier(storageService);
});
