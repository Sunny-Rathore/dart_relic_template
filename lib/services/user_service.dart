import 'package:dart_server/exceptions/app_exceptions.dart';
import 'package:dart_server/models/address_model.dart';
import 'package:dart_server/models/user_model.dart';
import 'package:dart_server/repositories/address_repository.dart';
import 'package:dart_server/repositories/user_repository.dart';
import 'package:dart_server/utils/response_util.dart';

class UserService {
  final UserRepository _userRepo;
  final AddressRepository _addressRepo;

  const UserService({
    required UserRepository userRepo,
    required AddressRepository addressRepo,
  }) : _userRepo = userRepo,
       _addressRepo = addressRepo;

  Future<PaginationResult<User>> getAll({
    required int page,
    required int limit,
  }) {
    return _userRepo.getAllWithPagination(page: page, limit: limit);
  }

  Future<List<User>> getAllUnpaged() {
    return _userRepo.getAll();
  }

  Future<User> findById(String id) async {
    final user = await _userRepo.findById(id);
    if (user == null) throw NoFoundException('User not found');
    return user;
  }

  Future<User> findMe(String id) async {
    final user = await _userRepo.findMe(id);
    if (user == null) throw NoFoundException('User not found');
    return user;
  }

  Future<bool> delete(String id) async {
    final deleted = await _userRepo.delete(id);
    if (!deleted) throw NoFoundException('User not found');
    return deleted;
  }
}
