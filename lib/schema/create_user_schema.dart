import 'package:dart_server/models/user_model.dart';
import 'package:zdart/zdart.dart';

final createUserSchema = Z.object({
  'name': Z.string().min(2).max(80).trim(),
  'email': Z.string().email().toLowerCase().trim(),
  "phone": Z.string().min(10).max(12),
  'password': Z.string().min(8).max(128),
  'role': Z
      .zenum(UserRole.values.map((e) => e.name).toList())
      .defaultValue(UserRole.user.name),
});
