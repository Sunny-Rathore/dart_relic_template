import 'package:dart_server/schema/category_schema.dart';
import 'package:mongo_dart/mongo_dart.dart';

class Category {
  final String? id;
  final String name;
  final String description;

  Category({this.id, required this.name, required this.description});

  Category copyWith({
    final String? id,
    final String? name,
    final String? description,
  }) => Category(
    id: id ?? this.id,
    name: name ?? this.name,
    description: description ?? this.description,
  );

  factory Category.fromMongo(Map<String, dynamic> doc) {
    return Category(
      id: (doc['_id'] as ObjectId).oid,
      name: doc['name'] as String,
      description: doc['description'] as String,
    );
  }

  factory Category.fromJson(Map<String, dynamic> json) {
    final data = categorySchema.parse(json);
    return Category(name: data['name'], description: json['description']);
  }

  // factory Category.fromReq(Map dto) =>
  //     Category(name: dto.name, description: dto.description);

  Map<String, dynamic> toMongo() => {
    '_id': id,
    'name': name,
    'description': description,
  };

  Map<String, dynamic> toJson() =>
      {'id': id, 'name': name, 'description': description}
        ..removeWhere((key, val) => val == null);

  String toSting() => 'Category(id:$id name: $name, description: $description)';
}
