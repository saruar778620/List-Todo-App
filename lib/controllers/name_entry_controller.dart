import 'package:flutter/foundation.dart';

class NameEntryController extends ChangeNotifier {
  String _name = '';

  String get name => _name;
  bool get canContinue => _name.trim().isNotEmpty;

  void updateName(String name) {
    if (_name == name) return;
    _name = name;
    notifyListeners();
  }
}
