import 'package:flutter/material.dart';
import 'package:news_app/providers/article_provider.dart';
import 'package:news_app/widgets/customarticles.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  final String category;
  const HomePage({required this.category, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Daily News")),
      body: Consumer<ArticleProvider>(
        builder: (context, value, child) {
          final data = value.articles?.articles;
          if (data == null) {
            value.getAllArticles(catogry: category);
            return const Center(child: CircularProgressIndicator());
          } else {
            return ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 28),
              itemCount: data.length,
              itemBuilder: (context, index) =>
                  CustomArticles(articles: data[index]),
            );
          }
        },
      ),
    );
  }
}
