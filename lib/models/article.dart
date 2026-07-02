class Article {
  final String? author;
  final String title;
  final String? description;
  final String url;
  final String? urlToImage;
  final String? publishedAt;
  final String? sourceName;

  Article({
    required this.title,
    required this.url,
    this.author,
    this.description,
    this.urlToImage,
    this.publishedAt,
    this.sourceName,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      title: json["title"] ?? "".toString(),
      url: json["url"] ?? "".toString(),
      author: json["author"],
      description: json["description"],
      urlToImage: json["urlToImage"],
      publishedAt: json["publishedAt"],
      sourceName: json["source"]["name"],
    );
  }
}
