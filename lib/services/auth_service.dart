import 'package:dio/dio.dart';
import 'package:news_app/models/auth_model.dart';

class AuthService {
  static Dio dio = Dio();
  static Future<AuthModel> login({
    required String email,
    required String password,
  }) async {
    try {
      Response logResponse = await dio.post(
        "https://elsewedyteam.runasp.net/api/Login/CheckUser",
        data: {"email": email, "password": password},
      );
      return AuthModel.fromJson(logResponse.data);
    } on DioException catch (dioError) {
      final details =
          dioError.response?.data ?? dioError.message ?? "Unknown error";

      throw Exception("Login failed: $details");
    }
  }
}
