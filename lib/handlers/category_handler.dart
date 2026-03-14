import 'package:dart_server/exceptions/app_exceptions.dart';
import 'package:dart_server/models/category_model.dart';
import 'package:dart_server/repositories/category_repository.dart';
import 'package:dart_server/utils/response_util.dart';
import 'package:dart_server/utils/validate.dart';
import 'package:relic/relic.dart';

class CategoryHandler {
  static final CategoryRepository _repo = CategoryRepository();

  static Future<Response> create(Request req) async {
    final Category dto = Category.fromJson(await req.readAsJson());

    final isExist = await _repo.findByName(dto.name);

    if (isExist != null) {
      throw BadRequestException('Category already exist');
    }

    Category category = await _repo.create(dto);
    print(category.toString());
    return Response.ok(
      body: responseBody<Category>(
        success: true,
        message: 'category created successfully',
        data: category,
      ),
    );
  }

  static Future<Response> findAll(Request req) async {
    List<Category> category = await _repo.findAll();
    return Response.ok(
      body: responseBody<List<Category>>(
        success: true,
        message: 'category fetched successfully',
        data: category,
      ),
    );
  }

  static Future<Response> findById(Request req) async {
    final id = req.pathParameters.raw[#id];

    if (id == null || !isValidObjectId(id)) {
      throw BadRequestException('invalid id');
    }

    Category? category = await _repo.findById(id);

    if (category == null) {
      throw NoFoundException('Category not fund');
    }

    return Response.ok(
      body: responseBody<Category>(
        success: true,
        message: 'category fetched successfully',
        data: category,
      ),
    );
  }
}
