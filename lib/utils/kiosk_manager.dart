import 'dart:io' show Platform;
import 'package:flutter/services.dart';

class KioskManager {
  static const platform = MethodChannel('com.smartmenu.kiosk/kiosk');

  Future<void> activateLockTask() async {
    if (Platform.isAndroid) {
      try {
        await platform.invokeMethod('activateLockTask');
      } on PlatformException catch (e) {
        throw 'Failed to activate kiosk mode: ${e.message}';
      }
    }
  }

  Future<void> stopLockTask() async {
    if (Platform.isAndroid) {
      try {
        await platform.invokeMethod('exitLockTask');
      } on PlatformException catch (e) {
        throw 'Failed to exit kiosk mode: ${e.message}';
      }
    }
  }
}
