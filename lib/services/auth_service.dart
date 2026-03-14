import 'package:dart_server/core/constants/app_constants.dart';
import 'package:dart_server/exceptions/app_exceptions.dart';
import 'package:dart_server/models/user_model.dart';
import 'package:dart_server/repositories/user_repository.dart';
import 'package:dart_server/services/hash_service.dart';
import 'package:dart_server/services/jwt_service.dart';

class AuthService {
  final UserRepository _userRepo;
  final HashService _hashService;
  final JwtService _jwtService;

  const AuthService({
    required UserRepository userRepo,
    required HashService hashService,
    required JwtService jwtService,
  }) : _userRepo = userRepo,
       _hashService = hashService,
       _jwtService = jwtService;

  Future<LoginResult> login(String email, password) async {
    final User? user = await _userRepo.findByEmail(email);
    if (user == null) throw BadRequestException('Invalid email');

    final bool isValid = _hashService.verify(
      plain: password,
      hashed: user.password!,
    );
    if (!isValid) throw UnauthorizedException('Invalid credentials');

    final String token = _jwtService.sign({
      'id': user.id!,
      'email': user.email,
    }, expiresIn: AppConstants.jwtExpiry);

    return LoginResult(user: user, token: token);
  }

  Future<User> register(User dto) async {
    final User? existing = await _userRepo.findByEmail(dto.email);
    if (existing != null) throw ConflictException('Email already in use');

    final String hashed = _hashService.hash(dto.password!);
    return _userRepo.create(dto.copyWith(password: hashed));
  }
}

/// Simple data class returned by [AuthService.login].
class LoginResult {
  final User user;
  final String token;
  const LoginResult({required this.user, required this.token});
}
