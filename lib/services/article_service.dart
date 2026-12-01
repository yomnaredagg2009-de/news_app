import 'package:dio/dio.dart';
import 'package:news_app/models/article_model.dart';

class ArticleService {
  static Dio dio = Dio();

  static Future<Articles> getAll({required String catogry}) async {
    try {
      Response getResponse = await dio.get(
        "https://newsapi.org/v2/top-headlines?country=us&category=$catogry&apiKey=a410b1724f84452c8df8a810efe34642",
      );
      return Articles.fromJson(getResponse.data);
    } on DioException catch (dioError) {
      final details =
          dioError.response?.data ?? dioError.message ?? "Unknown error";

      throw Exception(details);
    }
  }

  static Future<Articles> search({required String title}) async {
    try {
      Response getResponse = await dio.get(
        "https://newsapi.org/v2/everything?q=$title&from=2026-11-01&sortBy=publishedAt&apiKey=a15dcf220fc94f1f98bbc2a4f42c6b60",
      );
      return Articles.fromJson(getResponse.data);
    } on DioException catch (dioError) {
      final details =
          dioError.response?.data ?? dioError.message ?? "Unknown error";

      throw Exception("Login failed: $details");
    }
  }
}
