import 'dart:io';

import 'package:dart_server/config/env.dart';
import 'package:dart_server/core/di/locator.dart';
import 'package:dart_server/core/logger/app_logger.dart';
import 'package:dart_server/database/database.dart';
import 'package:dart_server/middleware/cors_middleware.dart';
import 'package:dart_server/middleware/error_middleware.dart';
import 'package:dart_server/routes/api_router.dart';
import 'package:relic/relic.dart';

Future<void> createApp(Env env) async {
  // 1. Connect to the database
  await Database.connect(env);

  // 2. Wire up all dependencies
  setupLocator();

  // 3. Build and start the HTTP server
  final app = RelicApp();
  final server = RelicServer(
    () => IOAdapter.bind(InternetAddress.anyIPv4, port: env.port),
  );

  AppRouter.register(app);

  final handler = Pipeline()
      .addMiddleware(errorMiddleware())
      .addMiddleware(corsMiddleware())
      .addHandler(app.asHandler);

  await server.mountAndStart(handler);

  AppLogger.info('Server is running on http://localhost:${env.port}');
}
