import 'package:flutter/material.dart';
import 'package:news_reader/DetailPage.dart';
import 'package:news_reader/models/article.dart';
import 'package:news_reader/services/news_service.dart';

// import 'articles_local.dart';

// getting new sources: https://newsapi.org/v2/top-headlines/sources?category=general&apiKey=apiKey&language=en
// getting news: https://newsapi.org/v2/everything?sources=fox-news&from=2026-06-27&sortBy=popularity&pageSize=20&apiKey=apikey&to=2026-06-27

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final NewsService newsService = NewsService();
  final List<String> categories = const [
    "General",
    "Science",
    "Technology",
    "Sports",
    "Business",
  ];

  final List<Icon> iconCategories = const [
    Icon(Icons.newspaper),
    Icon(Icons.science),
    Icon(Icons.computer),
    Icon(Icons.sports_soccer),
    Icon(Icons.business),
  ];
  String selectedCategory = "General";
  bool loading = false;
  String? error;
  List<Article> articles = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    beginLoad();
  }

  Future<void> beginLoad() async {
    setState(() {
      loading = true;
      error = null;
      articles = [];
    });

    try {
      final res = await newsService.fetchTopHeadlines(category: selectedCategory);
      setState(() {
        articles = res.articles;
      });
    } catch (e) {
      setState(() {
        error = e.toString();
      });
    } finally {
      setState(() {
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("News Reader")),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            SizedBox(
              height: 52,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, idx) {
                  final c = categories[idx];
                  final myIcon = iconCategories[idx];
                  final selected = c == selectedCategory;
                  return ChoiceChip(
                    label: Text(c),
                    avatar: myIcon,
                    selected: selected,
                    onSelected: (_) {
                      if (selected) return;
                      setState(() {
                        selectedCategory = c;
                        beginLoad();
                      });
                    },
                  );
                },
                separatorBuilder: (_, _) => const SizedBox(width: 10),
                itemCount: categories.length,
              ),
            ),
            Expanded(
              child: Builder(
                builder: (_) {
                  if (loading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (error != null) {
                    return Center(child: Text("Error: $error"));
                  }
                  if (articles.isEmpty) {
                    return Center(child: const Text("No articles found"));
                  }
                  return ListView.separated(
                    itemCount: articles.length,
                    separatorBuilder: (_, _) => const Divider(height: 1),
                    itemBuilder: (context, i) {
                      final a = articles[i];
                      // print(a.source.name);
                      return ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: buildThumb(a.urlToImage),
                        title: Text(
                          a.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        subtitle: Text(
                          a.sourceName ?? "",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => Detailpage(article: a),
                            ),
                          );
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget buildThumb(String? url) {
  if (url == null || url.isEmpty) {
    return const SizedBox(
      width: 44,
      height: 44,
      child: Icon(Icons.image_not_supported),
    );
  }
  return ClipRRect(
    borderRadius: BorderRadiusGeometry.circular(8),
    child: Image.network(
      url,
      width: 44,
      height: 44,
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) => const SizedBox(
        height: 44,
        width: 44,
        child: Icon(Icons.image_not_supported),
      ),
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return const SizedBox(
          height: 44,
          width: 44,
          child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
        );
      },
    ),
  );
}
