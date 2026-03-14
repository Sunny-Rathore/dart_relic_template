import 'dart:convert';

import 'package:mongo_dart/mongo_dart.dart';
import 'package:relic/relic.dart';

Body responseBody<T>({
  required bool success,
  required String message,
  T? data,
}) => Body.fromString(
  jsonEncode({"success": success, "message": message, "data": ?data}),
  mimeType: MimeType.json,
);

class Paginator {
  static Future<PaginationResult<T>> paginate<T>({
    required int page,
    required int limit,
    required DbCollection collection,
    required T Function(Map<String, dynamic>) from,
    Map<String, dynamic>? filter,
  }) async {
    final int skip = (page - 1) * limit;
    final int total = await collection.count(filter ?? {});
    final totalPages = (total / limit).ceil();
    final query = where.skip(skip).limit(limit).raw(filter ?? {});
    final result = await collection.find(query).toList();

    return PaginationResult<T>(
      page: page,
      limit: limit,
      total: total,
      totalPages: totalPages,
      data: result.map((e) => from(e)).toList(),
    );
  }
}

class PaginationResult<T> {
  final int page;
  final int limit;
  final int total;
  final int totalPages;
  final List<dynamic> data;

  PaginationResult({
    required this.page,
    required this.limit,
    required this.total,
    required this.totalPages,
    required this.data,
  });

  Map<String, dynamic> toJson() => {
    'page': page,
    'limit': limit,
    'total': total,
    'totalPages': totalPages,
    'data': data,
  };
}
