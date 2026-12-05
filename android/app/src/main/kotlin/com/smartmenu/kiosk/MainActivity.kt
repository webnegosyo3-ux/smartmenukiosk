package com.smartmenu.kiosk

import android.view.WindowManager
import android.view.View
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
                    "hideStatusBar" -> {
                        hideStatusBar()
                        result.success(null)
                    }
                    "hideNavigationBar" -> {
                        hideNavigationBar()
                        result.success(null)
                    }
                    "setWakeLock" -> {
                        val enable = call.argument<Boolean>("enable") ?: false
                        setWakeLock(enable)
                        result.success(null)
                    }
                    else -> result.notImplemented()
                }
            }
    }

    private fun hideStatusBar() {
        window.setFlags(
            WindowManager.LayoutParams.FLAG_FULLSCREEN,
            WindowManager.LayoutParams.FLAG_FULLSCREEN
        )
    }

    private fun hideNavigationBar() {
        window.decorView.systemUiVisibility = (
            View.SYSTEM_UI_FLAG_HIDE_NAVIGATION
                or View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY
                or View.SYSTEM_UI_FLAG_FULLSCREEN
                or View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION
                or View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN
            )
    }

    private fun setWakeLock(enable: Boolean) {
        if (enable) {
            window.addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
        } else {
            window.clearFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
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
        // Only allow exiting via the app UI.
    }

    override fun onWindowFocusChanged(hasFocus: Boolean) {
        super.onWindowFocusChanged(hasFocus)
        if (hasFocus) {
            hideNavigationBar()
        }
    }
}
