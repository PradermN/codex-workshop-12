import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RouterNotifier extends ChangeNotifier {
  bool _isSplashComplete = false;
  bool _isOnboardingComplete = false;

  bool get isSplashComplete => _isSplashComplete;
  bool get isOnboardingComplete => _isOnboardingComplete;

  void setSplashComplete(bool value) {
    if (_isSplashComplete != value) {
      _isSplashComplete = value;
      notifyListeners();
    }
  }

  void setOnboardingComplete(bool value) {
    if (_isOnboardingComplete != value) {
      _isOnboardingComplete = value;
      notifyListeners();
    }
  }
}

final routerNotifierProvider = Provider<RouterNotifier>((ref) {
  return RouterNotifier();
});
