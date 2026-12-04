package com.hydratrack.hydratrack

import android.app.KeyguardManager
import android.content.Intent
import android.os.Build
import android.os.Bundle
import android.view.WindowManager
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

/**
 * Reminder alarms launch this activity through a full-screen intent. Only
 * then may it appear above the lock screen and turn the screen on (like an
 * alarm clock); the permission is withdrawn once the alarm is answered or
 * the app leaves the screen, so the app is never reachable from the lock
 * screen otherwise.
 */
class MainActivity : FlutterActivity() {

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        applyAlarmWindow(intent)
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        applyAlarmWindow(intent)
    }

    override fun onStop() {
        super.onStop()
        setAlarmWindow(false)
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "release" -> {
                        setAlarmWindow(false)
                        result.success(null)
                    }
                    else -> result.notImplemented()
                }
            }
    }

    private fun applyAlarmWindow(intent: Intent?) {
        // flutter_local_notifications launches with this action for taps and
        // full-screen intents.
        if (intent?.action == "SELECT_NOTIFICATION") {
            val keyguard = getSystemService(KEYGUARD_SERVICE) as KeyguardManager
            if (keyguard.isKeyguardLocked) setAlarmWindow(true)
        }
    }

    private fun setAlarmWindow(on: Boolean) {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O_MR1) {
            setShowWhenLocked(on)
            setTurnScreenOn(on)
        } else {
            @Suppress("DEPRECATION")
            val flags = WindowManager.LayoutParams.FLAG_SHOW_WHEN_LOCKED or
                WindowManager.LayoutParams.FLAG_TURN_SCREEN_ON
            @Suppress("DEPRECATION")
            if (on) window.addFlags(flags) else window.clearFlags(flags)
        }
    }

    private companion object {
        const val CHANNEL = "hydratrack/alarm_window"
    }
}
