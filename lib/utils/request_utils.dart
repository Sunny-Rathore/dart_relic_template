import 'dart:convert';

import 'package:dart_server/exceptions/app_exceptions.dart';
import 'package:relic/relic.dart';

extension RequestExtensions on Request {
  /// Parses the request body as JSON.
  /// Throws [BadRequestException] on parse failure.
  Future<Map<String, dynamic>> readAsJson() async {
    try {
      final body = await readAsString();
      if (body.isEmpty) return {};
      final decoded = jsonDecode(body);
      if (decoded is! Map<String, dynamic>) {
        throw BadRequestException('Request body must be a JSON object');
      }
      return decoded;
    } on FormatException {
      throw BadRequestException('Invalid JSON in request body');
    }
  }
}
