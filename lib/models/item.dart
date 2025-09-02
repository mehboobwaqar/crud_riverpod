class Item {
 final String id;
 final String name;
  final  bool isFavorite;

 Item({required this.id, required this.name, required this.isFavorite});

 Item copywith({String? id, String? name, bool? isFavorite}) {
   return Item(
     id: id ?? this.id,
     name: name ?? this.name,
     isFavorite: isFavorite ?? this.isFavorite,

   );
 }
}