import 'package:flutter/material.dart';

class AdminProvider extends ChangeNotifier {
  bool isAdmin = false;
  void isAdminOrUser(bool checkk) {
    isAdmin = checkk;
    notifyListeners();
  }
}
