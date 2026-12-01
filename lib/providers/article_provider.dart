import 'package:flutter/material.dart';
import 'package:news_app/models/article_model.dart';
import 'package:news_app/services/article_service.dart';

class ArticleProvider extends ChangeNotifier {
  Articles? articles;
  Articles? sArticles;

  Future<void> getAllArticles({required String catogry}) async {
    articles = await ArticleService.getAll(catogry: catogry);
    notifyListeners();
  }

  Future<void> search({required String title}) async {
    sArticles = await ArticleService.search(title: title);
    notifyListeners();
  }
}
