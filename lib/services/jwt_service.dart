import 'package:dart_jsonwebtoken/dart_jsonwebtoken.dart';
import 'package:dart_server/core/constants/app_constants.dart';
import 'package:dart_server/exceptions/app_exceptions.dart';

class JwtService {
  final String _secret;

  JwtService({String? secret})
    : _secret = secret ?? AppConstants.jwtSecretFallback;

  String sign(
    Map<String, dynamic> payload, {
    Duration? expiresIn = AppConstants.jwtExpiry,
  }) {
    final jwt = JWT(payload);
    return jwt.sign(SecretKey(_secret), expiresIn: expiresIn);
  }

  Map<String, dynamic> verify(String token) {
    try {
      final jwt = JWT.verify(token, SecretKey(_secret));
      return jwt.payload as Map<String, dynamic>;
    } on JWTExpiredException {
      throw UnauthorizedException('Token has expired');
    } on JWTException catch (e) {
      throw UnauthorizedException('Token error: ${e.message}');
    }
  }

  Map<String, dynamic>? decode(String token) {
    try {
      return (JWT.decode(token).payload as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }
}
