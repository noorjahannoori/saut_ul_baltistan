// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:saut_ul_baltistan/model/model.dart';

// class ApiService {
//   static const String baseUrl = "http://localhost:5000/api/v1";

//   static Future<List<IslamicPost>> fetchIslamicPosts() async {
//     final response = await http.get(Uri.parse("$baseUrl/islamic-post"));

//     if (response.statusCode == 200) {
//       final data = json.decode(response.body);
//       List<dynamic> list = data["data"];

//       return list.map((e) => IslamicPost.fromJson(e)).toList();
//     } else {
//       throw Exception("Failed to load posts");
//     }
//   }
// }
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:saut_ul_baltistan/model/model.dart';

class ApiService {
  // 🔥 Chrome ke liye localhost mat likho
  
  static const String baseUrl = "https://islamicapp-nu.vercel.app/api/v1";

  static Future<List<IslamicPost>> fetchIslamicPosts() async {
    final response = await http.get(Uri.parse("$baseUrl/islamic-post"));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      List<dynamic> list = data["data"];

      return list.map((e) => IslamicPost.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load posts");
    }
  }
}
