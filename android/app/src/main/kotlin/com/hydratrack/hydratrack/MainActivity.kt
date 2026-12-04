package com.hydratrack.hydratrack

import android.app.KeyguardManager
import android.content.Context
import android.content.Intent
import android.media.AudioAttributes
import android.media.MediaPlayer
import android.media.RingtoneManager
import android.os.Build
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.os.VibrationEffect
import android.os.Vibrator
import android.os.VibratorManager
import android.view.WindowManager
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

/**
 * Reminder alarms launch this activity through a full-screen intent. Only
 * then may it appear above the lock screen and turn the screen on (like an
 * alarm clock); that is withdrawn once the alarm is answered or the app
 * leaves the screen, so the app is never reachable from the lock screen
 * otherwise.
 *
 * While the alarm screen is showing, the app itself plays the alarm tone in
 * a loop (some phones cut notification sounds short) and vibrates, until
 * Done / Snooze / Stop, the app leaves the screen, or a safety limit.
 */
class MainActivity : FlutterActivity() {

    private var player: MediaPlayer? = null
    private var vibrator: Vibrator? = null
    private val handler = Handler(Looper.getMainLooper())
    private val autoStop = Runnable { stopRinging() }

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
        stopRinging()
        setAlarmWindow(false)
    }

    override fun onDestroy() {
        stopRinging()
        super.onDestroy()
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "release" -> {
                        stopRinging()
                        setAlarmWindow(false)
                        result.success(null)
                    }
                    "startRinging" -> {
                        startRinging()
                        result.success(null)
                    }
                    "stopRinging" -> {
                        stopRinging()
                        result.success(null)
                    }
                    else -> result.notImplemented()
                }
            }
    }

    // ------------------------------------------------------------ ringing

    private fun startRinging() {
        stopRinging()
        val uri = RingtoneManager.getActualDefaultRingtoneUri(this, RingtoneManager.TYPE_ALARM)
            ?: RingtoneManager.getDefaultUri(RingtoneManager.TYPE_ALARM)
            ?: RingtoneManager.getDefaultUri(RingtoneManager.TYPE_RINGTONE)
        try {
            player = MediaPlayer().apply {
                setAudioAttributes(
                    AudioAttributes.Builder()
                        .setUsage(AudioAttributes.USAGE_ALARM)
                        .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION)
                        .build()
                )
                setDataSource(this@MainActivity, uri)
                isLooping = true
                prepare()
                start()
            }
        } catch (e: Exception) {
            player?.release()
            player = null
        }
        vibrator = vibratorService()?.also { v ->
            val pattern = longArrayOf(0, 800, 600)
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                v.vibrate(VibrationEffect.createWaveform(pattern, 0))
            } else {
                @Suppress("DEPRECATION")
                v.vibrate(pattern, 0)
            }
        }
        // Keep the screen on while ringing so it is not cut off by the
        // screen timeout; never ring for more than the safety limit.
        window.addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
        handler.postDelayed(autoStop, MAX_RING_MS)
    }

    private fun stopRinging() {
        handler.removeCallbacks(autoStop)
        player?.let {
            try {
                if (it.isPlaying) it.stop()
            } catch (_: Exception) {
            }
            it.release()
        }
        player = null
        vibrator?.cancel()
        vibrator = null
        window.clearFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
    }

    private fun vibratorService(): Vibrator? =
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            (getSystemService(Context.VIBRATOR_MANAGER_SERVICE) as? VibratorManager)
                ?.defaultVibrator
        } else {
            @Suppress("DEPRECATION")
            getSystemService(Context.VIBRATOR_SERVICE) as? Vibrator
        }

    // -------------------------------------------------- lock-screen window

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

        /** Like alarm clocks: stop by itself after 10 minutes. */
        const val MAX_RING_MS = 10L * 60 * 1000
    }
}
