import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppStateProvider extends ChangeNotifier {
  late SharedPreferences _prefs;

  String _kioskUrl = '';
  bool _kioskModeActive = false;

  String get kioskUrl => _kioskUrl;
  bool get kioskModeActive => _kioskModeActive;

  AppStateProvider() {
    _initialize();
  }

  Future<void> _initialize() async {
    _prefs = await SharedPreferences.getInstance();
    _kioskUrl = _prefs.getString('kiosk_url') ?? '';
    _kioskModeActive = false;
    notifyListeners();
  }

  Future<void> setKioskUrl(String url) async {
    _kioskUrl = url;
    await _prefs.setString('kiosk_url', url);
    notifyListeners();
  }

  Future<void> setKioskModeActive(bool active) async {
    _kioskModeActive = active;
    notifyListeners();
  }
}
