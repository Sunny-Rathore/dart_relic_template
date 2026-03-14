import 'package:bcrypt/bcrypt.dart';

class HashService {
  String hash(String plain) => BCrypt.hashpw(plain, BCrypt.gensalt());

  bool verify({required String plain, required String hashed}) =>
      BCrypt.checkpw(plain, hashed);
}
