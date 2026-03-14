import 'package:dart_server/core/di/locator.dart';
import 'package:dart_server/exceptions/app_exceptions.dart';
import 'package:dart_server/services/jwt_service.dart';
import 'package:relic/relic.dart';

Middleware authMiddleware() {
  final jwtService = locator<JwtService>();
  return (Handler next) {
    return (Request req) async {
      if (req.method == Method.options) {
        return next(req);
      }
      final String? token = _extractToken(req);
      if (token == null) {
        throw UnauthorizedException('missing token');
      }
      final payload = jwtService.verify(token);
      final updatedReq = req.copyWith(
        headers: Headers.fromMap({
          'x-auth-id': [payload['id'].toString()],
          'x-auth-email': [payload['email'].toString()],
          'x-auth-role': [payload['role'].toString()],
        }),
      );
      return next(updatedReq);
    };
  };
}

String? _extractToken(Request req) {
  final AuthorizationHeader? auth = req.headers.authorization;
  if (auth == null) return null;
  if (!auth.headerValue.startsWith('Bearer ')) return null;
  return auth.headerValue.substring(7);
}
