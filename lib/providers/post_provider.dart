import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../model/model.dart';
import '../model/categery_model.dart'; // ✅ ADD THIS

class PostProvider extends ChangeNotifier {
  List<IslamicPost> posts = [];
  List<CategoryModel> categories = []; // ✅ ADD THIS

  bool isLoading = false;

  // ================= POSTS =================
  Future<void> fetchPosts() async {
    try {
      isLoading = true;
      notifyListeners();

      final res = await http.get(
        Uri.parse("http://qasida.programmerssinc.com/api/posts"),
      );

      final data = jsonDecode(res.body)['data'];

      posts = data.map<IslamicPost>((e) => IslamicPost.fromJson(e)).toList();

      final prefs = await SharedPreferences.getInstance();
      prefs.setString("posts", jsonEncode(data));
    } catch (e) {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getString("posts");

      if (saved != null) {
        final data = jsonDecode(saved);
        posts = data.map<IslamicPost>((e) => IslamicPost.fromJson(e)).toList();
      }
    }

    isLoading = false;
    notifyListeners();
  }

  // ================= CATEGORIES =================
  Future<void> fetchCategories() async {
    try {
      final res = await http.get(
        Uri.parse("http://qasida.programmerssinc.com/api/categories"),
      );

      print("STATUS: ${res.statusCode}");
      print("BODY: ${res.body}");

      final body = jsonDecode(res.body);

      List data;

      if (body is Map && body.containsKey('data')) {
        data = body['data'];
      } else if (body is List) {
        data = body;
      } else {
        data = [];
      }

      categories = data.map((e) => CategoryModel.fromJson(e)).toList();
    } catch (e) {
      print("CATEGORY ERROR: $e");
    }

    notifyListeners();
  }
}
