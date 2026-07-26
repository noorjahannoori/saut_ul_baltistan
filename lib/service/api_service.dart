import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:saut_ul_baltistan/model/categery_model.dart';
import 'package:saut_ul_baltistan/model/model.dart';

class ApiService {
  static const String baseUrl = "http://qasida.programmerssinc.com";

  static Future<List<IslamicPost>> fetchPosts() async {
    final response = await http.get(
      Uri.parse("http://qasida.programmerssinc.com/api/posts"),
    );

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);

      final List dataList = decoded['data']; // 🔥 IMPORTANT

      return dataList.map((json) => IslamicPost.fromJson(json)).toList();
    } else {
      throw Exception("Failed to load posts");
    }
  }

  /// 🔹 CATEGORIES
  static Future<List<CategoryModel>> fetchCategories() async {
    final response = await http.get(Uri.parse("$baseUrl/api/categories"));

    print("Category Response: ${response.body}"); // debugging

    if (response.statusCode == 200) {
      final decoded = json.decode(response.body);

      final List data = decoded is List ? decoded : decoded['data'];

      return data.map((e) => CategoryModel.fromJson(e)).toList();
    } else {
      throw Exception("Category API Error");
    }
  }

  /// 🔹 POSTS BY CATEGORY
  static Future<List<IslamicPost>> fetchPostsByCategory(int categoryId) async {
    final response = await http.get(
      Uri.parse("$baseUrl/api/posts?category_id=$categoryId"),
    );

    if (response.statusCode == 200) {
      final body = json.decode(response.body);
      final List data = body['data'];

      return data.map((e) => IslamicPost.fromJson(e)).toList();
    } else {
      throw Exception("Category Posts Error");
    }
  }
}
