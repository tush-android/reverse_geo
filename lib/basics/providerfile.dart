import 'package:flutter/material.dart';

class CounterProvider with ChangeNotifier {
  int _c = 0;
  int get c => _c;
  void increment() {
    _c++;
    notifyListeners(); //tells the ui to rebuild
  }
}
