import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:river_pod/models/item.dart';

class ItemProvider extends StateNotifier<List<Item>> {
  ItemProvider() : super([]);

  final List<Item> _allItems = []; 

  void addItem(String name) {
    final item = Item(id: DateTime.now().toString(), name: name, isFavorite: false);
    _allItems.add(item); 
    state = [..._allItems];  
  }

  void removeItem(String id) {
    _allItems.removeWhere((item) => item.id == id);
    state = [..._allItems];
    // state = List.from(_allItems); also use this instead of ... operator
  }

  void updateItem(String id, String newName) {
    final index = _allItems.indexWhere((item) => item.id == id);
    if (index != -1) {
      _allItems[index] = _allItems[index].copywith(name: newName);
      state =  [..._allItems];
    }
  }

  void searchItem(String search) {
    if (search.isEmpty) {
      state =  [..._allItems];
    } else {
      state = _allItems
          .where((item) =>
              item.name.toLowerCase().contains(search.toLowerCase()))
          .toList();
    }
  }
  void toggleFavorite(String id) {
    final index = _allItems.indexWhere((item) => item.id == id);
    if (_allItems[index].isFavorite) {
      _allItems[index] = _allItems[index].copywith(isFavorite: false);
      state = [..._allItems];
    } else {
      _allItems[index] = _allItems[index].copywith(isFavorite: true);
      state = [..._allItems];
    }
  }
  void showAll() {
    state = [..._allItems];
  }
  void showFavorites() {
    state = _allItems.where((item) => item.isFavorite).toList();
  }
}

final itemProvider = StateNotifierProvider<ItemProvider, List<Item>>((ref) {
  return ItemProvider();
});
