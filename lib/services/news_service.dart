import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:news_reader/config.dart';
import 'package:news_reader/models/news_response.dart';

class NewsService {
  final http.Client clientEnd;

  NewsService({http.Client? client})
      : clientEnd =
      client ??
          http
              .Client(); // If you pass a client, clientEnd becomes that | If you don’t pass client (it’s null), clientEnd is created as a new http.Client()

  Future<NewsResponse> fetchTopHeadlines({
    required String category,
    int pageSize = 20,
  }) async {
    final String apiCategory = mapCategory(category);
    final appConfig = AppConfig();
    final myKey = await appConfig.apiKey;
    final uri = Uri.parse("${AppConfig.baseUrl}/top-headlines?category=$apiCategory&language=en&apiKey=$myKey&pageSize=$pageSize");
    // print("url---: $uri");
    final res = await clientEnd.get(uri);

    if (res.statusCode != 200){
      throw Exception("Failed to load news ${res.statusCode}");
    }

    final decoded = jsonDecode(res.body) as Map<String, dynamic>;
    return NewsResponse.fromJson(decoded);
  }

  String mapCategory(String category) {
    switch (category) {
    case "Science":
    return "science";
    case "Technology":
    return "technology";
    case "Sports":
    return "sports";
    case "Business":
    return "business";
    case "General":
    default:
    return "general";
    }
  }
}
