import 'package:zdart/zdart.dart';

final categorySchema = Z.object({
  'name': Z.string(),
  'description': Z.string(),
});

// class CategoryDTO {
//   final String name;
//   final String description;

//   CategoryDTO({required this.name, required this.description});

//   factory CategoryDTO.fromJson(Map<String, dynamic> json) {
//     if (json['name'] == null) {
//       throw BadRequestException('name is required');
//     }
//     if (json['description'] == null) {
//       throw BadRequestException('description is required');
//     }
//     return CategoryDTO(
//       name: json['name'] as String,
//       description: json['description'] as String,
//     );
//   }
// }
