import 'package:flutter/material.dart';

class DataProvider with ChangeNotifier {
  String _itemId = "";
  String _message = "";

  String get itemId => _itemId;
  String get message => _message;

  void setData(String itemId, String message) {
    _itemId = itemId;
    _message = message;
    notifyListeners();
  }
}