import 'package:dart_server/core/logger/app_logger.dart';
import 'package:dart_server/exceptions/app_exceptions.dart';
import 'package:dart_server/utils/response_util.dart';
import 'package:relic/relic.dart';
import 'package:zdart/zdart.dart';

Middleware errorMiddleware() {
  return (Handler next) {
    return (Request req) async {
      try {
        return await next(req);
      } on AppException catch (e) {
        AppLogger.warning('[${e.statusCode}] ${e.message}');
        return Response(
          e.statusCode,
          body: responseBody(success: false, message: e.message),
        );
      } on ZodException catch (e) {
        return Response.badRequest(
          body: responseBody(success: false, message: e.message),
        );
      } catch (e, stackTrace) {
        // Unexpected errors — log with full stack trace
        AppLogger.error('Unhandled error', error: e, stackTrace: stackTrace);
        return Response.internalServerError(
          body: responseBody(success: false, message: 'Internal Server Error'),
        );
      }
    };
  };
}
