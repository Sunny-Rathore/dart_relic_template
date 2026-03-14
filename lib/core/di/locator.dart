import 'package:dart_server/config/env.dart';
import 'package:dart_server/repositories/address_repository.dart';
import 'package:dart_server/repositories/category_repository.dart';
import 'package:dart_server/repositories/room_repository.dart';
import 'package:dart_server/repositories/user_repository.dart';
import 'package:dart_server/services/auth_service.dart';
import 'package:dart_server/services/hash_service.dart';
import 'package:dart_server/services/jwt_service.dart';
import 'package:dart_server/services/room_service.dart';
import 'package:dart_server/services/user_service.dart';
import 'package:get_it/get_it.dart';

/// Global service locator instance.
final GetIt locator = GetIt.instance;

/// Call this once in [createApp] before starting the server.
///
/// Register order: infrastructure → repositories → services.
void setupLocator() {
  // ── Infrastructure ─────────────────────────────────────────────────
  locator.registerLazySingleton<HashService>(() => HashService());
  locator.registerLazySingleton<JwtService>(() => JwtService());
  locator.registerLazySingleton<Env>(() => Env.load());

  // ── Repositories ──────────────────────────────────────────────────
  locator.registerLazySingleton<UserRepository>(() => UserRepository());
  locator.registerLazySingleton<AddressRepository>(() => AddressRepository());
  locator.registerLazySingleton<CategoryRepository>(() => CategoryRepository());
  locator.registerLazySingleton<RoomRepository>(() => RoomRepository());

  // ── Services ──────────────────────────────────────────────────────
  locator.registerLazySingleton<AuthService>(
    () => AuthService(
      userRepo: locator<UserRepository>(),
      hashService: locator<HashService>(),
      jwtService: locator<JwtService>(),
    ),
  );

  locator.registerLazySingleton<UserService>(
    () => UserService(
      addressRepo: locator<AddressRepository>(),
      userRepo: locator<UserRepository>(),
    ),
  );
  locator.registerLazySingleton<RoomService>(
    () => RoomService(
      roomRepo: locator<RoomRepository>(),
      userRepo: locator<UserRepository>(),
    ),
  );
}
