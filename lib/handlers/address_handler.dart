import 'package:dart_server/models/address_model.dart';
import 'package:dart_server/models/user_model.dart';
import 'package:dart_server/repositories/address_repository.dart';
import 'package:dart_server/repositories/user_repository.dart';
import 'package:dart_server/utils/response_util.dart';
import 'package:dart_server/utils/validate.dart';
import 'package:relic/relic.dart';

class AddressHandler {
  static final AddressRepository _repository = AddressRepository();
  static final UserRepository _userRepo = UserRepository();

  static Future<Response> findAll(Request req) async {
    final List<UserAddress> address = await _repository.findAll();
    return Response.ok(
      body: responseBody<List<UserAddress>>(
        success: false,
        message: 'address fetched successfully',
        data: address,
      ),
    );
  }

  static Future<Response> insertOne(Request req) async {
    UserAddress addressDto = UserAddress.fromJson(await req.readAsJson());
    User? user = await _userRepo.findById(addressDto.userId);

    if (user == null) {
      return Response.badRequest(
        body: responseBody(success: false, message: 'user not found'),
      );
    }

    final UserAddress address = await _repository.insertOne(addressDto);

    return Response.ok(
      body: responseBody<UserAddress>(
        success: false,
        message: 'address fetched successfully',
        data: address,
      ),
    );
  }
}
