import 'dart:convert';

import 'package:dart_server/core/di/locator.dart';
import 'package:dart_server/models/user_model.dart';
import 'package:dart_server/schema/create_user_schema.dart';
import 'package:dart_server/services/auth_service.dart';
import 'package:dart_server/utils/response_util.dart';
import 'package:dart_server/utils/validate.dart';
import 'package:relic/relic.dart';

class AuthHandler {
  static final AuthService _authService = locator<AuthService>();

  //-----Login-------//
  static Future<Response> login(Request req) async {
    final data = createUserSchema.parse(await req.readAsJson());
    final result = await _authService.login(data['email'], data['password']);

    return Response.ok(
      body: Body.fromString(
        jsonEncode({
          'success': true,
          'message': 'Login successful',
          'data': result.user,
          'token': result.token,
        }),
        mimeType: MimeType.json,
      ),
    );
  }

  //-----Register-------//
  static Future<Response> register(Request req) async {
    final User dto = User.fromJson(await req.readAsJson());
    final User user = await _authService.register(dto);

    return Response.ok(
      body: responseBody<User>(
        success: true,
        message: 'User registered successfully',
        data: user,
      ),
    );
  }
}
