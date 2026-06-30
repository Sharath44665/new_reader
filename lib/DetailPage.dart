import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:news_reader/articles.dart';

class Detailpage extends StatelessWidget {
  final Article article;
  const Detailpage({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Detail page"),),
    );
  }
}
