import 'package:flutter/foundation.dart';

class CrashState extends ChangeNotifier {
  bool _hasCrashed = false;

  bool get hasCrashed => _hasCrashed;

  void crash() {
    _hasCrashed = true;
    notifyListeners();
  }

  void reset() {
    _hasCrashed = false;
    notifyListeners();
  }
}

final CrashState crashState = CrashState();
