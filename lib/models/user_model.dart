import 'package:dart_server/schema/create_user_schema.dart';
import 'package:mongo_dart/mongo_dart.dart';

class User {
  String? id;
  String name;
  String email;
  String phone;
  String? password;
  UserRole role;
  String? profileImage;
  bool? verified;
  String? createdAt;
  String? updatedAt;

  User({
    this.id,
    required this.name,
    required this.email,
    required this.phone,
    this.password,
    required this.role,
    this.profileImage,
    this.verified,
    this.createdAt,
    this.updatedAt,
  });

  User copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    String? password,
    UserRole? role,
    String? profileImage,
    bool? verified,
    String? createdAt,
    String? updatedAt,
  }) => User(
    id: id ?? this.id,
    name: name ?? this.name,
    email: email ?? this.email,
    phone: phone ?? this.phone,
    password: password ?? this.password,
    role: role ?? this.role,
    profileImage: profileImage ?? this.profileImage,
    verified: verified ?? this.verified,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );

  factory User.fromJson(Map<String, dynamic> json) {
    final data = createUserSchema.parse(json);
    return User(
      name: data["name"],
      email: data["email"],
      phone: data["phone"],
      password: data["password"],
      role: UserRole.fromString(data['role']),
      profileImage: null,
      verified: true,
      createdAt: DateTime.now().toUtc().toIso8601String(),
      updatedAt: DateTime.now().toUtc().toIso8601String(),
    );
  }

  factory User.fromMongo(Map<String, dynamic> map) => User(
    id: (map["_id"] as ObjectId).oid,
    name: map["name"],
    email: map["email"],
    phone: map["phone"],
    password: map["password"],
    role: UserRole.fromString(map['role']),
    profileImage: map["profileImage"],
    verified: map["verified"],
    createdAt: map['createdAt'],
    updatedAt: map['updatedAt'],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "email": email,
    "phone": phone,
    "role": role.name,
    "profileImage": profileImage,
    "verified": verified,
    "createdAt": createdAt,
    "updatedAt": updatedAt,
  };

  Map<String, dynamic> toMongo() => {
    "name": name,
    "email": email,
    "phone": phone,
    "password": password,
    "role": role.name,
    "profileImage": profileImage,
    "verified": verified,
    "createdAt": createdAt,
    "updatedAt": updatedAt,
  };
}

enum UserRole {
  owner,
  user,
  admin;

  static UserRole fromString(String? raw) => UserRole.values.firstWhere(
    (role) => role.name.toLowerCase() == raw?.toLowerCase(),
    orElse: () => UserRole.user,
  );
}
