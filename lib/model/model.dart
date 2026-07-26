// class IslamicPost {
//   final int id;
//   final String title;
//   final String description;
//   final String details;
//   final String category;
//   final int categoryId;
//   final String author;
//   final String? pdf;
//   final String? image;
//   final String? audio;
//   final DateTime createdAt;

//   IslamicPost({
//     required this.id,
//     required this.title,
//     required this.description,
//     required this.details,
//     required this.category,
//     required this.categoryId,
//     required this.author,
//     this.pdf,
//     this.image,
//     this.audio,
//     required this.createdAt,
//   });

//   factory IslamicPost.fromJson(Map<String, dynamic> json) {
//     return IslamicPost(
//       id: int.tryParse(json['id'].toString()) ?? 0,
//       title: json['title'] ?? '',
//       description: json['description'] ?? '',
//       details: json['details'] ?? '',
//       category: json['category'] ?? '',
//       categoryId: int.tryParse(json['category_id'].toString()) ?? 0,
//       author: json['author'] ?? '',
//       pdf: json['pdf_url'],
//       image: json['image_url'],
//       audio: json['audio_url'],
//       createdAt: DateTime.tryParse(json['created_at'] ?? '') ?? DateTime.now(),
//     );
//   }
// }
class IslamicPost {
  final int id;
  final String title;
  final String description;
  final String details;
  final String category;
  final int categoryId;
  final String author;
  final String? pdf;
  final String? image;
  final String? audio;
  final DateTime createdAt;

  IslamicPost({
    required this.id,
    required this.title,
    required this.description,
    required this.details,
    required this.category,
    required this.categoryId,
    required this.author,
    this.pdf,
    this.image,
    this.audio,
    required this.createdAt,
  });

  factory IslamicPost.fromJson(Map<String, dynamic> json) {
    return IslamicPost(
      id: int.tryParse(json['id'].toString()) ?? 0,
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      details: json['details'] ?? '',
      category: json['category'] ?? '',
      categoryId: int.tryParse(json['category_id'].toString()) ?? 0,
      author: json['author'] ?? '',
      pdf: json['pdf_url'],
      image: json['image_url'],
      audio: json['audio_url'],
      createdAt: DateTime.tryParse(json['created_at'] ?? '') ?? DateTime.now(),
    );
  }
}
