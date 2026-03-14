import 'dart:convert';

import 'package:mongo_dart/mongo_dart.dart';
import 'package:relic/relic.dart';

extension Validate on Request {
  Future<T> validateBody<T>(
    T Function(Map<String, dynamic> map) function,
  ) async {
    final rawBody = await readAsString();
    final jsonBody = rawBody.isEmpty ? {} : jsonDecode(rawBody);
    return function(jsonBody);
  }

  Future readAsJson() async {
    final rawBody = await readAsString();
    final jsonBody = rawBody.isEmpty ? {} : jsonDecode(rawBody);
    return jsonBody;
  }
}

bool isValidObjectId(String id) {
  try {
    ObjectId.fromHexString(id);
    return true;
  } catch (_) {
    return false;
  }
}
