// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import '../model/model.dart';

// class FavoriteProvider extends ChangeNotifier {
//   List<IslamicPost> favorites = [];

//   // ✅ LOAD FAVORITES
//   Future<void> loadFavorites() async {
//     final prefs = await SharedPreferences.getInstance();
//     final data = prefs.getString('favorites');

//     if (data != null) {
//       final List decoded = jsonDecode(data);
//       favorites = decoded.map((e) => IslamicPost.fromJson(e)).toList();
//       notifyListeners();
//     }
//   }

//   // ✅ SAVE FAVORITES
//   Future<void> saveFavorites() async {
//     final prefs = await SharedPreferences.getInstance();

//     final data = favorites
//         .map(
//           (e) => {
//             "id": e.id,
//             "title": e.title,
//             "description": e.description,
//             "details": e.details,
//             "category": e.category,
//             "category_id": e.categoryId,
//             "author": e.author,
//             "pdf_url": e.pdf,
//             "image_url": e.image,
//             "audio_url": e.audio,
//             "created_at": e.createdAt.toIso8601String(),
//           },
//         )
//         .toList();

//     await prefs.setString('favorites', jsonEncode(data));
//   }

//   // ❤️ TOGGLE FAVORITE
//   void toggleFavorite(IslamicPost post) {
//     if (favorites.any((p) => p.id == post.id)) {
//       favorites.removeWhere((p) => p.id == post.id);
//     } else {
//       favorites.add(post);
//     }

//     saveFavorites(); // 🔥 IMPORTANT
//     notifyListeners();
//   }

//   bool isFavorite(IslamicPost post) {
//     return favorites.any((p) => p.id == post.id);
//   }
// }
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../model/model.dart';

class FavoriteProvider extends ChangeNotifier {
  List<IslamicPost> favorites = [];

  // ✅ LOAD FAVORITES
  Future<void> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString('favorites');

    if (data != null) {
      final List decoded = jsonDecode(data);
      favorites = decoded.map((e) => IslamicPost.fromJson(e)).toList();
      notifyListeners();
    }
  }

  // ✅ SAVE FAVORITES
  Future<void> saveFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    final data = favorites
        .map(
          (e) => {
            "id": e.id,
            "title": e.title,
            "description": e.description,
            "details": e.details,
            "category": e.category,
            "category_id": e.categoryId,
            "author": e.author,
            "pdf_url": e.pdf,
            "image_url": e.image,
            "audio_url": e.audio,
            "created_at": e.createdAt.toIso8601String(),
          },
        )
        .toList();

    await prefs.setString('favorites', jsonEncode(data));
  }

  // ❤️ TOGGLE FAVORITE
  void toggleFavorite(IslamicPost post) {
    if (favorites.any((p) => p.id == post.id)) {
      favorites.removeWhere((p) => p.id == post.id);
    } else {
      favorites.add(post);
    }

    saveFavorites(); // 🔥 IMPORTANT
    notifyListeners();
  }

  bool isFavorite(IslamicPost post) {
    return favorites.any((p) => p.id == post.id);
  }
}
