import 'dart:io' show Platform;
import 'dart:ui' show Size;

import 'package:window_manager/window_manager.dart';

class WindowsKioskManager {
  static Future<void> enterFullscreen() async {
    if (!Platform.isWindows) return;

    try {
      await windowManager.setFullScreen(true);
      await windowManager.setAlwaysOnTop(true);
    } catch (e) {
      throw 'Failed to enter fullscreen: $e';
    }
  }

  static Future<void> exitFullscreen() async {
    if (!Platform.isWindows) return;

    try {
      await windowManager.setFullScreen(false);
      await windowManager.setAlwaysOnTop(false);
    } catch (e) {
      throw 'Failed to exit fullscreen: $e';
    }
  }

  static Future<void> setWindowSize(int width, int height) async {
    if (!Platform.isWindows) return;

    try {
      await windowManager.setSize(Size(width.toDouble(), height.toDouble()));
    } catch (e) {
      throw 'Failed to set window size: $e';
    }
  }
}
