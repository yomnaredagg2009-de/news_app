import 'package:flutter/material.dart';
import 'package:news_app/providers/article_provider.dart';
import 'package:news_app/screens/home_page.dart';
import 'package:provider/provider.dart';

class CategoryWidget extends StatelessWidget {
  final String text;
  final Color color;

  const CategoryWidget({super.key, required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.read<ArticleProvider>().articles = null;
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => HomePage(category: text.toLowerCase()),
          ),
        );
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        alignment: Alignment.center,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
