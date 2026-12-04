package com.hydratrack.hydratrack

import android.app.KeyguardManager
import android.content.Intent
import android.media.RingtoneManager
import android.net.Uri
import android.os.Build
import android.os.Bundle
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
 * The alarm tone itself is played by the hydra_ringer service (it keeps
 * ringing until the reminder is answered, even if this screen goes away).
 */
class MainActivity : FlutterActivity() {

    private var pendingPick: MethodChannel.Result? = null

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
        // Ringing (a service) continues until the reminder is answered; only
        // the lock-screen window is withdrawn.
        setAlarmWindow(false)
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "release" -> {
                        window.clearFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
                        setAlarmWindow(false)
                        result.success(null)
                    }
                    "keepScreenOn" -> {
                        window.addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
                        result.success(null)
                    }
                    "pickSound" -> pickSound(call.argument<String>("current"), result)
                    else -> result.notImplemented()
                }
            }
    }

    // ------------------------------------------------------- tone picker

    /** Opens the system tone picker (it previews tones itself). */
    private fun pickSound(current: String?, result: MethodChannel.Result) {
        pendingPick?.success(null)
        pendingPick = result
        val intent = Intent(RingtoneManager.ACTION_RINGTONE_PICKER).apply {
            putExtra(RingtoneManager.EXTRA_RINGTONE_TYPE, RingtoneManager.TYPE_ALL)
            putExtra(RingtoneManager.EXTRA_RINGTONE_SHOW_DEFAULT, true)
            putExtra(RingtoneManager.EXTRA_RINGTONE_SHOW_SILENT, false)
            putExtra(
                RingtoneManager.EXTRA_RINGTONE_DEFAULT_URI,
                RingtoneManager.getDefaultUri(RingtoneManager.TYPE_ALARM),
            )
            putExtra(
                RingtoneManager.EXTRA_RINGTONE_EXISTING_URI,
                Uri.parse(current ?: DEFAULT_ALARM),
            )
        }
        try {
            @Suppress("DEPRECATION")
            startActivityForResult(intent, PICK_SOUND)
        } catch (e: Exception) {
            pendingPick = null
            result.error("no_picker", e.message, null)
        }
    }

    @Deprecated("Activity result API is not available on FlutterActivity")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        @Suppress("DEPRECATION")
        super.onActivityResult(requestCode, resultCode, data)
        if (requestCode != PICK_SOUND) return
        val result = pendingPick ?: return
        pendingPick = null
        if (resultCode != RESULT_OK) {
            result.success(null) // cancelled: keep the current tone
            return
        }
        @Suppress("DEPRECATION")
        val uri: Uri? = data?.getParcelableExtra(RingtoneManager.EXTRA_RINGTONE_PICKED_URI)
        if (uri == null || RingtoneManager.isDefault(uri)) {
            result.success(mapOf("uri" to null, "name" to null))
            return
        }
        val name = try {
            RingtoneManager.getRingtone(this, uri)?.getTitle(this)
        } catch (_: Exception) {
            null
        }
        result.success(mapOf("uri" to uri.toString(), "name" to name))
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
        const val PICK_SOUND = 4101
        const val DEFAULT_ALARM = "content://settings/system/alarm_alert"

    }
}
