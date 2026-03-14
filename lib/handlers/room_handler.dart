import 'package:dart_server/core/di/locator.dart';
import 'package:dart_server/models/room_model.dart';
import 'package:dart_server/repositories/room_repository.dart';
import 'package:dart_server/services/room_service.dart';
import 'package:dart_server/utils/request_utils.dart';
import 'package:dart_server/utils/response_util.dart';
import 'package:relic/relic.dart';

class RoomHandler {
  static final RoomService _roomService = locator<RoomService>();

  static Future<Response> createOne(Request req) async {
    Room room = await _roomService.createOne(
      Room.fromJson(await req.readAsJson()),
    );
    return Response.ok(
      body: responseBody<Room>(
        success: false,
        message: 'room added successfully',
        data: room,
      ),
    );
  }

  static Future<Response> findAll(Request req) async {
    PaginationResult<Room> rooms = await _roomService.findAll(
      page: 1,
      limit: 10,
    );
    return Response.ok(
      body: responseBody<PaginationResult<Room>>(
        success: false,
        message: 'room fetched successfully',
        data: rooms,
      ),
    );
  }
}
