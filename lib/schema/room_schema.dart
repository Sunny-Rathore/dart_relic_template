import 'package:zdart/zdart.dart';

final createRoomSchema = Z.object({
  'ownerId': Z.string(),

  'title': Z.string().min(5).max(120).trim(),

  'description': Z.string().min(10).max(500).trim(),

  'price': Z.number().positive(),

  'deposit': Z.number().positive(),

  'roomType': Z.zenum(['single', 'double', '1bhk', '2bhk', 'pg']),

  'furnished': Z.boolean(),

  'amenities': Z.array(Z.string()).optional(),

  'images': Z.array(Z.string()).optional(),

  'address': Z.object({
    'city': Z.string().min(2).max(80),
    'area': Z.string().min(2).max(80),
    'fullAddress': Z.string().min(5).max(200),
  }),

  'location': Z.object({
    'type': Z.literal('Point'),
    'coordinates': Z.array(Z.number()).length(2), // [longitude, latitude]
  }),

  'available': Z.boolean().defaultValue(true),
});
