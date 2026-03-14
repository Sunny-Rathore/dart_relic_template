import 'dart:convert';

import 'package:dart_server/utils/response_util.dart';
import 'package:relic/relic.dart';
import 'package:zdart/zdart.dart';

Middleware validateBodySafe(ZObject schema) {
  return (Handler next) {
    return (Request request) async {
      final raw = await request.readAsString();
      if (raw.isEmpty) {
        return Response.badRequest(
          body: responseBody(
            success: false,
            message: 'Request body must not be empty',
          ),
        );
      }

      late Map<String, dynamic> json;
      try {
        json = jsonDecode(raw) as Map<String, dynamic>;
      } on FormatException {
        return Response.badRequest(
          body: responseBody(
            success: false,
            message: 'Invalid JSON in request body',
          ),
        );
      }

      schema.parse(json);

      return next(request);
    };
  };
}
