package com.smartmenu.kiosk

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private val CHANNEL = "com.smartmenu.kiosk/kiosk"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "activateLockTask" -> {
                        activateLockTask()
                        result.success(null)
                    }
                    "exitLockTask" -> {
                        stopLockTask()
                        result.success(null)
                    }
                    else -> result.notImplemented()
                }
            }
    }

    private fun activateLockTask() {
        try {
            startLockTask()
        } catch (e: Exception) {
            // Lock task mode requires the app to be allowlisted (device owner).
        }
    }

    override fun onBackPressed() {
        // Block back button during kiosk mode.
        // Only allow exiting via the app UI (5 left swipes).
    }
}
