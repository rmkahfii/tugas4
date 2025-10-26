import 'dart:convert';
import 'package:http/http.dart' as http;
import 'articel_model.dart';

class NewsService {
  static const String _apiKey = '97673928cffb43ba9a164d7393d09a79';
  static const String _baseUrl =
      'https://newsapi.org/v2/everything?q=indonesia'; // pakai "everything"

  Future<List<Article>> fetchNews() async {
    final response = await http.get(Uri.parse('$_baseUrl&apiKey=$_apiKey'));

    print('Response: ${response.body}'); // debug untuk memastikan

    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      if (data['status'] == 'ok') {
        List<Article> articles = [];
        for (var item in data['articles']) {
          articles.add(Article.fromJson(item));
        }
        return articles;
      } else {
        throw Exception('Error API: ${data['message']}');
      }
    } else {
      throw Exception('HTTP Error: ${response.statusCode}');
    }
  }
}
