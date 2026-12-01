import 'package:flutter/material.dart';
import 'package:news_app/models/auth_model.dart';
import 'package:news_app/services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  AuthModel? model;

  Future<bool> login({required String email, required String password}) async {
    final result = await AuthService.login(email: email, password: password);
    model = result;
    return result.status;
  }
}
