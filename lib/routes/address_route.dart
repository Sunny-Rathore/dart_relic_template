import 'package:dart_server/handlers/address_handler.dart';
import 'package:dart_server/middleware/auth_middleware.dart';
import 'package:relic/relic.dart';

RelicRouter get addressRouter => RelicRouter()
  ..use('/', authMiddleware())
  ..get('/', AddressHandler.findAll)
  ..post('/', AddressHandler.insertOne);
