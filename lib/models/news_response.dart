import 'package:news_reader/models/article.dart';

class NewsResponse {
  final List<Article> articles;

  NewsResponse({required this.articles});

  factory NewsResponse.fromJson(Map<String, dynamic> json) {
    final list = (json["articles"] as List<dynamic>? ?? []);

    return NewsResponse(
      articles: list
          .map((e) => Article.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}
