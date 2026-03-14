import 'package:dart_server/database/database.dart';
import 'package:dart_server/models/address_model.dart';
import 'package:mongo_dart/mongo_dart.dart';

class AddressRepository {
  DbCollection get collection => Database.instance.collection('address');

  Future<UserAddress> insertOne(UserAddress address) async {
    final result = await collection.insertOne(address.toMongo());
    address.id = (result.id as ObjectId).oid;
    return address;
  }

  Future<List<UserAddress>> findAll() async {
    final result = collection.find();
    return result.map(UserAddress.fromMongo).toList();
  }

  Future<UserAddress?> findById(String id) async {
    final result = await collection.findOne(
      where.eq('_id', ObjectId.fromHexString(id)),
    );
    if (result == null) return null;
    return UserAddress.fromMongo(result);
  }

  Future<List<UserAddress>> findByUserId(String id) async {
    final result = collection.find(where.eq('userId', id));
    return result.map(UserAddress.fromMongo).toList();
  }
}
