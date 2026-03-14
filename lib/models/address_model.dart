import 'package:dart_server/schema/address_schema.dart';
import 'package:mongo_dart/mongo_dart.dart';

class UserAddress {
  String? id;
  final String userId;
  final bool isDefault;
  final String? fullName;
  final String? phone;
  final String addressLine1;
  final String? addressLine2;
  final String? city;
  final String? state;
  final String? pinCode;
  final String country;
  final String addressType;
  final DateTime createdAt;

  UserAddress({
    this.id,
    required this.userId,
    this.isDefault = false,
    this.fullName,
    this.phone,
    required this.addressLine1,
    this.addressLine2,
    this.city,
    this.state,
    this.pinCode,
    this.country = 'India',
    this.addressType = 'home',
    required this.createdAt,
  });

  UserAddress copyWith({
    String? id,
    String? userId,
    bool? isDefault,
    String? fullName,
    String? phone,
    String? addressLine1,
    String? addressLine2,
    String? city,
    String? state,
    String? pinCode,
    String? country,
    String? addressType,
    DateTime? createdAt,
  }) {
    return UserAddress(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      isDefault: isDefault ?? this.isDefault,
      fullName: fullName ?? this.fullName,
      phone: phone ?? this.phone,
      addressLine1: addressLine1 ?? this.addressLine1,
      addressLine2: addressLine2 ?? this.addressLine2,
      city: city ?? this.city,
      state: state ?? this.state,
      pinCode: pinCode ?? this.pinCode,
      country: country ?? this.country,
      addressType: addressType ?? this.addressType,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  factory UserAddress.fromJson(Map<String, dynamic> json) {
    final data = addressSchema.parse(json);
    return UserAddress(
      userId: data['userId'] as String,
      isDefault: data['isDefault'] as bool? ?? false,
      fullName: data['fullName'] as String?,
      phone: data['phone'] as String?,
      addressLine1: data['addressLine1'] as String,
      addressLine2: data['addressLine2'] as String?,
      city: data['city'] as String?,
      state: data['state'] as String?,
      pinCode: data['pinCode'] as String?,
      country: data['country'] as String? ?? 'India',
      addressType: data['addressType'] as String? ?? 'home',
      createdAt: DateTime.now().toUtc(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'userId': userId,
    'isDefault': isDefault,
    'fullName': fullName,
    'phone': phone,
    'addressLine1': addressLine1,
    'addressLine2': addressLine2,
    'city': city,
    'state': state,
    'pinCode': pinCode,
    'country': country,
    'addressType': addressType,
    'createdAt': createdAt.toIso8601String(),
  }..removeWhere((key, val) => val == null);

  factory UserAddress.fromMongo(Map<String, dynamic> doc) {
    return UserAddress(
      id: (doc['_id'] as ObjectId).oid,
      userId: doc['userId'] ?? "",
      isDefault: doc['isDefault'] as bool? ?? false,
      fullName: doc['fullName'] as String?,
      phone: doc['phone'] as String?,
      addressLine1: doc['addressLine1'] as String,
      addressLine2: doc['addressLine2'] as String?,
      city: doc['city'] as String?,
      state: doc['state'] as String?,
      pinCode: doc['pinCode'] as String?,
      country: doc['country'] as String? ?? 'India',
      addressType: doc['addressType'] as String? ?? 'home',
      createdAt: doc['createdAt'] as DateTime? ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMongo() => {
    'userId': userId,
    'isDefault': isDefault,
    'fullName': fullName,
    'phone': phone,
    'addressLine1': addressLine1,
    'addressLine2': addressLine2,
    'city': city,
    'state': state,
    'pinCode': pinCode,
    'country': country,
    'addressType': addressType,
    'createdAt': createdAt,
  };
}
