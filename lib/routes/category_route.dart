import 'package:dart_server/handlers/category_handler.dart';
import 'package:dart_server/middleware/auth_middleware.dart';
import 'package:relic/relic.dart';

RelicRouter get categoryRouter => RelicRouter()
  ..use('/', authMiddleware())
  ..post('/', CategoryHandler.create)
  ..get('/:id', CategoryHandler.findById)
  ..get('/', CategoryHandler.findAll);
