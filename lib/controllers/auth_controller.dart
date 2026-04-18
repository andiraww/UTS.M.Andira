import 'package:flutter/material.dart';

class AuthController extends ChangeNotifier {
  String username = '';
  bool isLogin = false;

  void login(String user) {
    username = user;
    isLogin = true;
    notifyListeners();
  }

  void logout() {
    username = '';
    isLogin = false;
    notifyListeners();
  }
}