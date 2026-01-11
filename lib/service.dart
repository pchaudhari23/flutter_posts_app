import 'dart:convert';
import 'package:http/http.dart' as http;
import 'models/post.dart';
import 'models/comment.dart';
import 'models/user.dart';

class AppService {
  static const _baseUrl = 'https://jsonplaceholder.typicode.com';

  static Future<List<Post>> fetchPosts() async {
    final res = await http.get(Uri.parse('$_baseUrl/posts'));
    final List data = json.decode(res.body);
    return data.map((e) => Post.fromJson(e)).toList();
  }

  static Future<List<Comment>> fetchComments(int postId) async {
    final res =
        await http.get(Uri.parse('$_baseUrl/comments?postId=$postId'));
    final List data = json.decode(res.body);
    return data.map((e) => Comment.fromJson(e)).toList();
  }

  static Future<User> fetchUser(int userId) async {
    final res = await http.get(Uri.parse('$_baseUrl/users/$userId'));
    return User.fromJson(json.decode(res.body));
  }
}
