import 'dart:io' show Platform;
import 'package:flutter/services.dart';
import '../providers/app_state_provider.dart';

class KioskManager {
  static const platform = MethodChannel('com.smartmenu.kiosk/kiosk');

  Future<void> activateKioskMode({
    required DeviceType deviceType,
  }) async {
    try {
      switch (deviceType) {
        case DeviceType.android:
          await _activateAndroidKiosk();
          break;
        case DeviceType.ios:
          await _activateIosKiosk();
          break;
        case DeviceType.windows:
          await _activateWindowsKiosk();
          break;
      }
    } on PlatformException catch (e) {
      throw 'Failed to activate kiosk mode: ${e.message}';
    }
  }

  Future<void> exitKioskMode({
    required DeviceType deviceType,
  }) async {
    try {
      switch (deviceType) {
        case DeviceType.android:
          await _exitAndroidKiosk();
          break;
        case DeviceType.ios:
          // iOS doesn't require specific exit handling
          break;
        case DeviceType.windows:
          await _exitWindowsKiosk();
          break;
      }
    } on PlatformException catch (e) {
      throw 'Failed to exit kiosk mode: ${e.message}';
    }
  }

  Future<void> _activateAndroidKiosk() async {
    if (Platform.isAndroid) {
      await platform.invokeMethod('activateLockTask');
    }
  }

  Future<void> _exitAndroidKiosk() async {
    if (Platform.isAndroid) {
      await platform.invokeMethod('exitLockTask');
    }
  }

  Future<void> _activateIosKiosk() async {
    // iOS kiosk activation is handled via Guided Access
    // User follows manual steps, no programmatic activation needed
    // Apps cannot directly activate Guided Access on iOS
    if (Platform.isIOS) {
      // Show user instructions via UI instead
      return;
    }
  }

  Future<void> _activateWindowsKiosk() async {
    if (Platform.isWindows) {
      await platform.invokeMethod('enterFullscreen');
    }
  }

  Future<void> _exitWindowsKiosk() async {
    if (Platform.isWindows) {
      await platform.invokeMethod('exitFullscreen');
    }
  }

  Future<void> setWakeLock(bool enable) async {
    try {
      await platform.invokeMethod('setWakeLock', {'enable': enable});
    } on PlatformException catch (e) {
      throw 'Failed to set wake lock: ${e.message}';
    }
  }

  Future<void> hideStatusBar() async {
    try {
      if (Platform.isAndroid) {
        await platform.invokeMethod('hideStatusBar');
      }
    } on PlatformException catch (e) {
      throw 'Failed to hide status bar: ${e.message}';
    }
  }

  Future<void> hideNavigationBar() async {
    try {
      if (Platform.isAndroid) {
        await platform.invokeMethod('hideNavigationBar');
      }
    } on PlatformException catch (e) {
      throw 'Failed to hide navigation bar: ${e.message}';
    }
  }
}
