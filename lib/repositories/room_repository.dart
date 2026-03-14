import 'package:dart_server/core/constants/app_constants.dart';
import 'package:dart_server/database/database.dart';
import 'package:dart_server/models/room_model.dart';
import 'package:dart_server/utils/response_util.dart';
import 'package:mongo_dart/mongo_dart.dart';

class RoomRepository {
  static final DbCollection _collection = Database.instance.collection(
    AppConstants.roomCollection,
  );

  Future<Room> createOne(Room room) async {
    final result = await _collection.insertOne(room.toMongo());
    return room.copyWith(id: (result.id as ObjectId).oid);
  }

  Future<PaginationResult<Room>> findAll({
    required int page,
    required int limit,
  }) async {
    return await Paginator.paginate<Room>(
      page: page,
      limit: limit,
      collection: _collection,
      from: Room.fromMongo,
    );
  }
}
