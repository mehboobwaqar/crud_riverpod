import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:river_pod/riverpod/item_provider.dart';

class AddItems extends ConsumerWidget {
   AddItems({super.key, required this.id, required this.action});

  final TextEditingController _nameController = TextEditingController();
  final String action;
  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final refRead = ref.read(itemProvider.notifier);
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Enter Item Name',
              ),
            ),
            SizedBox(height: 10,),
            ElevatedButton(onPressed: (){
              final name = _nameController.text;
              action == 'add' ? refRead.addItem(name) : refRead.updateItem(id, name);
              
              Navigator.of(context).pop();
            },
             child: const Text("Add Item"))
          ],
        ),
      ),

    );
  }
}