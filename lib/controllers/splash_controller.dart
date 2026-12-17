import 'dart:async';

import 'package:flutter/foundation.dart';

class SplashController extends ChangeNotifier {
  SplashController({this.duration = const Duration(seconds: 2)});

  final Duration duration;
  Timer? _timer;
  bool _isComplete = false;

  bool get isComplete => _isComplete;

  void start() {
    _timer?.cancel();
    _isComplete = false;
    _timer = Timer(duration, () {
      _isComplete = true;
      notifyListeners();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
