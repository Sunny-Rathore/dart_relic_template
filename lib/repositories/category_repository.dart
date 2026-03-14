import 'package:dart_server/database/collections.dart';
import 'package:dart_server/database/database.dart';
import 'package:dart_server/models/category_model.dart';
import 'package:mongo_dart/mongo_dart.dart';

class CategoryRepository {
  final DbCollection _col = Database.instance.collection(
    Collections.categories,
  );

  Future<Category> create(Category category) async {
    final result = await _col.insertOne(category.toMongo());
    return category.copyWith(id: (result.id as ObjectId).oid);
  }

  Future<List<Category>> findAll() async {
    final doc = _col.find();
    return doc.map(Category.fromMongo).toList();
  }

  Future<Category?> findById(String id) async {
    final doc = await _col.findOne(where.eq('_id', ObjectId.fromHexString(id)));
    if (doc != null) {
      return Category.fromMongo(doc);
    }
    return null;
  }

  Future<Category?> findByName(String name) async {
    final doc = await _col.findOne(where.eq('name', name));
    if (doc != null) {
      return Category.fromMongo(doc);
    }
    return null;
  }
}
