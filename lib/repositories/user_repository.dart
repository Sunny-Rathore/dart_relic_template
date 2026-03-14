import 'package:dart_server/core/constants/app_constants.dart';
import 'package:dart_server/database/database.dart';
import 'package:dart_server/models/user_model.dart';
import 'package:dart_server/utils/response_util.dart';
import 'package:mongo_dart/mongo_dart.dart';

class UserRepository {
  static DbCollection get _col =>
      Database.instance.collection(AppConstants.usersCollection);

  //------Create User------//
  Future<User> create(User user) async {
    final result = await _col.insertOne(user.toMongo());
    return user.copyWith(id: (result.id as ObjectId).oid);
  }

  //------Me------//
  Future<User?> findMe(String id) async {
    final doc = await _col.findOne({'_id': ObjectId.fromHexString(id)});
    if (doc == null) return null;
    return User.fromMongo(doc);
  }

  //------GetUsers------//
  Future<PaginationResult<User>> getAllWithPagination({
    required int page,
    required limit,
  }) async {
    return await Paginator.paginate<User>(
      page: page,
      limit: limit,
      collection: _col,
      from: User.fromMongo,
    );
  }

  //------UserList Without pagination------//
  Future<List<User>> getAll() async {
    final docs = _col.find();
    return docs.map(User.fromMongo).toList();
  }

  //------GetUserById------//
  Future<User?> findById(String id) async {
    final doc = await _col.findOne({'_id': ObjectId.fromHexString(id)});
    if (doc == null) return null;
    return User.fromMongo(doc);
  }

  Future<User?> findByEmail(String email) async {
    final doc = await _col.findOne({'email': email});
    if (doc == null) return null;
    return User.fromMongo(doc);
  }

  //------Update User------//
  Future<User> update(String id, User user) async {
    final doc = await _col.update({
      '_id': ObjectId.fromHexString(id),
    }, user.toMongo());
    return User.fromMongo(doc);
  }

  //------DeleteUser------//
  Future<bool> delete(String id) async {
    final result = await _col.deleteOne({'_id': ObjectId.fromHexString(id)});
    return result.nRemoved > 0;
  }
}
