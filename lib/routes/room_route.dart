import 'package:dart_server/handlers/room_handler.dart';
import 'package:relic/relic.dart';

final roomRouter = RelicRouter()
  ..post('/', RoomHandler.createOne)
  ..get('/', RoomHandler.findAll);
