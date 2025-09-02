import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:river_pod/riverpod/item_provider.dart';

class AddItems extends ConsumerWidget {
   AddItems({super.key, required this.id, required this.action, this.oldName = ""});

  final TextEditingController _nameController = TextEditingController();
  final String action;
  final String id;
  String oldName ;

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final refRead = ref.read(itemProvider.notifier);
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
  controller: _nameController..text = oldName.isNotEmpty ? oldName : _nameController.text,
  decoration: InputDecoration(
    border: const OutlineInputBorder(),
    labelText: oldName.isEmpty ? "Item Name" : null,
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