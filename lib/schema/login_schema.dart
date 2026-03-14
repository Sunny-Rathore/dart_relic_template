import 'package:zdart/zdart.dart';

final loginSchema = Z.object({
  'email': Z.string().email(),
  'password': Z.string().min(8),
});

// class LoginDto {
//   final String email;
//   final String password;

//   const LoginDto({required this.email, required this.password});

//   factory LoginDto.fromJson(Map<String, dynamic> json) {
//     if (json['email'] == null || !(json['email'].toString().contains('@'))) {
//       throw BadRequestException('invalid email');
//     }
//     if (json['password'] == null) {
//       throw BadRequestException('invalid password');
//     }
//     return LoginDto(email: json['email'], password: json['password']);
//   }

//   Map<String, dynamic> toJson() => {'email': email, 'password': password};
// }
