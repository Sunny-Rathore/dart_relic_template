import 'package:dart_server/exceptions/app_exceptions.dart';
import 'package:dart_server/models/address_model.dart';
import 'package:dart_server/models/user_model.dart';
import 'package:dart_server/repositories/address_repository.dart';
import 'package:dart_server/repositories/user_repository.dart';

class AddressService {
  final AddressRepository _addressRepo;
  final UserRepository _userRepo;

  const AddressService({
    required AddressRepository addressRepo,
    required UserRepository userRepo,
  }) : _addressRepo = addressRepo,
       _userRepo = userRepo;

  Future<List<UserAddress>> findAll() => _addressRepo.findAll();

  Future<UserAddress> create(UserAddress dto) async {
    // Business rule: the referenced user must exist
    final User? user = await _userRepo.findById(dto.userId);
    if (user == null) throw NoFoundException('User not found');

    return _addressRepo.insertOne(dto);
  }

  Future<UserAddress> findById(String id) async {
    final address = await _addressRepo.findById(id);
    if (address == null) throw NoFoundException('Address not found');
    return address;
  }
}
