import 'package:dart_server/exceptions/app_exceptions.dart';
import 'package:dart_server/models/room_model.dart';
import 'package:dart_server/models/user_model.dart';
import 'package:dart_server/repositories/room_repository.dart';
import 'package:dart_server/repositories/user_repository.dart';
import 'package:dart_server/utils/response_util.dart';

class RoomService {
  final RoomRepository _roomRepo;
  final UserRepository _userRepo;

  RoomService({required RoomRepository roomRepo, required userRepo})
    : _roomRepo = roomRepo,
      _userRepo = userRepo;

  Future<Room> createOne(Room room) async {
    final User? user = await _userRepo.findById(room.ownerId);
    if (user == null) throw BadRequestException('invalid owner id');
    return await _roomRepo.createOne(room);
  }

  Future<PaginationResult<Room>> findAll({
    required int page,
    required int limit,
  }) async {
    return await _roomRepo.findAll(page: page, limit: limit);
  }
}
