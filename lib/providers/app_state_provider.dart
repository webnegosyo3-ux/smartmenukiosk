import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum AppStep { welcome, kioskUrl, kioskMode, kiosk }

enum DeviceType { android, ios, windows }

class AppStateProvider extends ChangeNotifier {
  late SharedPreferences _prefs;
  
  AppStep _currentStep = AppStep.welcome;
  DeviceType _selectedDevice = DeviceType.android;
  String _kioskUrl = '';
  bool _kioskModeActive = false;
  bool _walkthroughCompleted = false;

  AppStep get currentStep => _currentStep;
  DeviceType get selectedDevice => _selectedDevice;
  String get kioskUrl => _kioskUrl;
  bool get kioskModeActive => _kioskModeActive;
  bool get walkthroughCompleted => _walkthroughCompleted;

  AppStateProvider() {
    _initialize();
  }

  Future<void> _initialize() async {
    _prefs = await SharedPreferences.getInstance();
    await _loadState();
  }

  Future<void> _loadState() async {
    // Load device type
    final deviceStr = _prefs.getString('selected_device') ?? 'android';
    _selectedDevice = DeviceType.values.firstWhere(
      (e) => e.toString() == 'DeviceType.$deviceStr',
      orElse: () => DeviceType.android,
    );

    // Load kiosk URL
    _kioskUrl = _prefs.getString('kiosk_url') ?? '';

    // Load walkthrough status
    _walkthroughCompleted = _prefs.getBool('walkthrough_completed') ?? false;

    // Set current step based on saved data
    if (_kioskUrl.isEmpty) {
      _currentStep = AppStep.welcome;
    } else if (!_walkthroughCompleted) {
      _currentStep = AppStep.kioskUrl;
    } else {
      _currentStep = AppStep.kioskMode;
    }

    notifyListeners();
  }

  Future<void> setDeviceType(DeviceType device) async {
    _selectedDevice = device;
    await _prefs.setString('selected_device', device.toString().split('.').last);
    notifyListeners();
  }

  Future<void> setKioskUrl(String url) async {
    _kioskUrl = url;
    await _prefs.setString('kiosk_url', url);
    _currentStep = AppStep.kioskMode;
    notifyListeners();
  }

  Future<void> setKioskModeActive(bool active) async {
    _kioskModeActive = active;
    notifyListeners();
  }

  Future<void> completeWalkthrough() async {
    _walkthroughCompleted = true;
    await _prefs.setBool('walkthrough_completed', true);
    _currentStep = AppStep.kioskMode;
    notifyListeners();
  }

  Future<void> resetToWelcome() async {
    _currentStep = AppStep.welcome;
    _kioskUrl = '';
    _kioskModeActive = false;
    _walkthroughCompleted = false;
    await _prefs.clear();
    notifyListeners();
  }

  Future<void> goToKioskMode() async {
    _currentStep = AppStep.kioskMode;
    notifyListeners();
  }
}
