import 'package:dart_server/handlers/user_handler.dart';
import 'package:dart_server/middleware/auth_middleware.dart';
import 'package:relic/relic.dart';

RelicRouter get userRouter => RelicRouter()
  ..use('/', authMiddleware())
  ..get('/', UserHandler.getAll)
  ..post('/:id', UserHandler.findById)
  ..get('/me', UserHandler.findMe)
  ..delete('/:id', UserHandler.delete);
