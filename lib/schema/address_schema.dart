import 'package:zdart/zdart.dart';

final addressSchema = Z.object({
  'userId': Z.string().objectId(),
  'isDefault': Z.boolean().defaultValue(false),
  'fullName': Z.string().min(2).max(100).optional(),
  'phone': Z.string().phone().optional(),
  'addressLine1': Z.string().nonempty().min(5).max(200),
  'addressLine2': Z.string().max(200).optional(),
  'city': Z.string().min(2).max(100).optional(),
  'state': Z.string().min(2).max(100).optional(),
  'pinCode': Z.string().pinCode().optional(),
  'country': Z.string().nonempty().defaultValue('India'),
  'addressType': Z.zenum(['home', 'work', 'other']).defaultValue('home'),
  'createdAt': Z.date(),
});
