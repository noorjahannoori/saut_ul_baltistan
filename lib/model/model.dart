// class IslamicPost {
//   final String id;
//   final String name;
//   final List<String> author;
//   final String description;
//   final String file; // PDF URL
//   final String category;

//   IslamicPost({
//     required this.id,
//     required this.name,
//     required this.author,
//     required this.description,
//     required this.file,
//     required this.category,
//   });

//   factory IslamicPost.fromJson(Map<String, dynamic> json) {
//     return IslamicPost(
//       id: json["_id"],
//       name: json["name"],
//       author: List<String>.from(json["author"]),
//       description: json["description"],
//       file: json["file"],
//       category: json["category"]["name"], // ✅ nested
//     );
//   }
// }
// class IslamicPost {
//   final String name;
//   final List<String> author;
//   final String description;
//   final String file;

//   IslamicPost({
//     required this.name,
//     required this.author,
//     required this.description,
//     required this.file,
//   });

//   factory IslamicPost.fromJson(Map<String, dynamic> json) {
//     return IslamicPost(
//       name: json['name'] ?? '',
//       author: List<String>.from(json['author'] ?? []),
//       description: json['description'] ?? '',
//       file: json['file'] ?? '', // 🔑 This should be secure_url
//     );
//   }
// }
class IslamicPost {
  final String id;
  final String name;
  final List<String> author;
  final String description;
  final dynamic category; // 👈 kabhi String ya Map aa sakta hai
  final String file;
  final DateTime createdAt;

  IslamicPost({
    required this.id,
    required this.name,
    required this.author,
    required this.description,
    required this.category,
    required this.file,
    required this.createdAt,
  });

  factory IslamicPost.fromJson(Map<String, dynamic> json) {
    return IslamicPost(
      id: json['_id'],
      name: json['name'],
      author: List<String>.from(json['author']),
      description: json['description'],
      category: json['category'], // 👈 string ya object dono handle
      file: json['file'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}
String getCategoryName(dynamic category) {
  if (category == null) return "";
  if (category is Map<String, dynamic>) {
    return category['name'] ?? "";
  }
  if (category is String) {
    return category; // agar sirf ID hai
  }
  return "";
}
