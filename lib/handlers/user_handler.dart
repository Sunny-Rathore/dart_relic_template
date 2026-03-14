import 'package:dart_server/core/constants/app_constants.dart';
import 'package:dart_server/core/di/locator.dart';
import 'package:dart_server/exceptions/app_exceptions.dart';
import 'package:dart_server/models/user_model.dart';
import 'package:dart_server/services/user_service.dart';
import 'package:dart_server/utils/response_util.dart';
import 'package:dart_server/utils/validate.dart';
import 'package:relic/relic.dart';

class UserHandler {
  static final UserService _userService = locator<UserService>();

  //-------GetAll-------------//
  static Future<Response> getAll(Request req) async {
    final int page =
        int.tryParse(req.queryParameters.raw['page'] ?? '') ??
        AppConstants.defaultPage;
    final int limit =
        int.tryParse(req.queryParameters.raw['limit'] ?? '') ??
        AppConstants.defaultLimit;
    final bool isPaginate =
        bool.tryParse(req.queryParameters.raw['paginate'] ?? 'true') ?? true;

    if (isPaginate) {
      final result = await _userService.getAll(page: page, limit: limit);

      return Response.ok(
        body: responseBody<PaginationResult<User>>(
          success: true,
          message: 'Users fetched successfully',
          data: result,
        ),
      );
    }

    final List<User> users = await _userService.getAllUnpaged();
    return Response.ok(
      body: responseBody<List<User>>(
        success: true,
        message: 'Users fetched successfully',
        data: users,
      ),
    );
  }

  //-------FindById-------------//
  static Future<Response> findById(Request req) async {
    final String? id = req.pathParameters.raw[#id];
    if (id == null || !isValidObjectId(id)) {
      throw BadRequestException('Invalid id');
    }

    final User user = await _userService.findById(id);
    return Response.ok(
      body: responseBody<User>(
        success: true,
        message: 'User fetched successfully',
        data: user,
      ),
    );
  }

  //-------FindMe-------------//
  static Future<Response> findMe(Request req) async {
    final String id = req.headers[AppConstants.authIdHeader]!.first;
    final User user = await _userService.findMe(id);
    return Response.ok(
      body: responseBody<User>(
        success: true,
        message: 'User fetched successfully',
        data: user,
      ),
    );
  }

  //-------Delete-------------//
  static Future<Response> delete(Request req) async {
    final String? id = req.pathParameters.raw[#id];
    if (id == null || !isValidObjectId(id)) {
      throw BadRequestException('Invalid id');
    }
    await _userService.delete(id);
    return Response.ok(
      body: responseBody<void>(
        success: true,
        message: 'User deleted successfully',
      ),
    );
  }
}
