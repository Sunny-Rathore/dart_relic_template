import 'package:relic/relic.dart';

Middleware corsMiddleware() {
  return (final Handler next) {
    return (final Request req) async {
      // Respond to CORS preflight OPTIONS requests.
      if (req.method == Method.options) {
        return Response.ok(
          body: Body.fromString(''),
          headers: Headers.build((final mh) {
            mh['Access-Control-Allow-Origin'] = ['*'];
            mh['Access-Control-Allow-Methods'] = [
              'GET, POST, PUT, DELETE, PATCH, OPTIONS',
            ];
            mh['Access-Control-Allow-Headers'] = [
              'Content-Type, Authorization, Accept, Origin, X-Requested-With',
            ];
          }),
        );
      }

      // Continue processing for non-preflight requests.
      final result = await next(req);

      // Inject CORS headers into the response.
      if (result is Response) {
        return result.copyWith(
          headers: result.headers.transform((final mh) {
            mh['Access-Control-Allow-Origin'] = ['*'];
            mh['Access-Control-Allow-Methods'] = [
              'GET, POST, PUT, DELETE, PATCH, OPTIONS',
            ];
            mh['Access-Control-Allow-Headers'] = [
              'Content-Type, Authorization, Accept, Origin, X-Requested-With',
            ];
          }),
        );
      }

      return result;
    };
  };
}
