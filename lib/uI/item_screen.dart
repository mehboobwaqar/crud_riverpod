import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:river_pod/riverpod/item_provider.dart';
import 'package:river_pod/uI/add_items.dart';
import 'package:river_pod/uI/search_item.dart';


class ItemList extends ConsumerWidget {
  const ItemList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final item = ref.watch(itemProvider);
    final reff = ref.read(itemProvider.notifier);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Item List'),
        backgroundColor: Colors.blueAccent,
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'All') {
                reff.showAll();
              }
              if (value == 'favorite') {
                reff.showFavorites();
              }
            },
            itemBuilder: (context) {
              return [
                const PopupMenuItem(
                  value: 'All',
                  child: Text('All'),
                ),
                const PopupMenuItem(
                  value: 'favorite',
                  child: Text('Favorite'),
                ),
              ];
            },
          ),
        ],
      ),
      body: Column(
        children: [
          SearchItem(),
          Expanded(
            child: ListView.builder(
                itemCount: item.length,
                itemBuilder: (context, index){
                  return ListTile(
                    title: Text(item[index].name),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: () {
                        Navigator.of(context).push(MaterialPageRoute(builder: (context) => AddItems(id: item[index].id, action: "edit", oldName: item[index].name)));
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () {
                        reff.removeItem(item[index].id);                  
                      },
                    ),
                    IconButton(
                      icon: item[index].isFavorite ? const Icon(Icons.favorite, color: Colors.red,) : const Icon(Icons.favorite_border_outlined),
                      onPressed: () {
                        reff.toggleFavorite(item[index].id);
                      },
                    ),
                    
                  ],
                ),
              );
            }
            ),
          ),
        
        ],
      ),
        floatingActionButton: FloatingActionButton(
      onPressed: () {
        Navigator.of(context).push(MaterialPageRoute(builder: (context) => AddItems(id: "", action: "add")));
      },
      child: const Icon(Icons.add),
    ),
    );
    
  }
}