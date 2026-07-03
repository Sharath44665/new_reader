import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:news_reader/articles_local.dart';
import 'package:news_reader/models/article.dart';

class Detailpage extends StatelessWidget {
  final Article article;

  const Detailpage({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    final String dateText = article.publishedAt ?? "";
    final sourceText = article.sourceName ?? "";
    final authorText = article.author ?? "";

    return Scaffold(
      appBar: AppBar(title: Text(article.title ?? "ArticleLocal")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (article.urlToImage != null && article.urlToImage!.isNotEmpty)
            ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(12),
              child: Image.network(
                article.urlToImage!,
                height: 220,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const SizedBox(
                  height: 220,
                  child: Center(child: Icon(Icons.broken_image)),
                ),
              ),
            ),
          const SizedBox(height: 12),
          Text(
            article.title,
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          if (sourceText.isNotEmpty ||
              dateText.isNotEmpty ||
              authorText.isNotEmpty)
            Text(
              [
                sourceText,
                DateFormat('dd-MMM-yyyy h.mm a', 'en_US').format(DateTime.parse(dateText).toLocal()).toLowerCase()  ,
                authorText,
              ].where((s) => s.isNotEmpty).join(" | "),
              style: Theme.of(context).textTheme.bodySmall,
            ),
          const SizedBox(height: 12),
          if (article.description != null && article.description!.isNotEmpty)
            Text(
              article.description!,
              style: Theme.of(context).textTheme.bodyMedium,
            )
          else
            const Text("No Description available"),
          const SizedBox(height: 18),
          Text(
            "Original link: ${article.url}",
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
