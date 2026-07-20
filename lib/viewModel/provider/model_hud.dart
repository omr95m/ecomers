import 'package:flutter/material.dart';

class ModalProgresHudProvider extends ChangeNotifier{
  bool isLoading=false;
  void changeProgresValue(bool val){
    isLoading=val;
    notifyListeners();
  }
}