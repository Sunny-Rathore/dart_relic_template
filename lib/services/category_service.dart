import 'package:dart_server/exceptions/app_exceptions.dart';
import 'package:dart_server/models/category_model.dart';
import 'package:dart_server/repositories/category_repository.dart';

class CategoryService {
  final CategoryRepository _repo;

  const CategoryService({required CategoryRepository repo}) : _repo = repo;

  Future<List<Category>> findAll() => _repo.findAll();

  Future<Category> create(Category category) async {
    // Business rule: category names must be unique
    final existing = await _repo.findByName(category.name);
    if (existing != null) throw ConflictException('Category already exists');

    return _repo.create(category);
  }

  Future<Category> findById(String id) async {
    final category = await _repo.findById(id);
    if (category == null) throw NoFoundException('Category not found');
    return category;
  }
}
