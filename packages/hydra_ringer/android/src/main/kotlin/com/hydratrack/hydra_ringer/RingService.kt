package com.hydratrack.hydra_ringer

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.app.Service
import android.content.Context
import android.content.Intent
import android.content.pm.ServiceInfo
import android.media.AudioAttributes
import android.media.MediaPlayer
import android.media.RingtoneManager
import android.net.Uri
import android.os.Build
import android.os.Handler
import android.os.IBinder
import android.os.Looper
import android.os.PowerManager
import android.os.VibrationEffect
import android.os.Vibrator
import android.os.VibratorManager

/**
 * Rings like an alarm clock: loops the tone on the alarm stream and
 * vibrates, independent of the notification (which phones may silence
 * after a while).
 *
 * For a reminder it keeps ringing while that reminder's notification is
 * still showing, i.e. until the user answers it (Done / Snooze in the
 * notification or in the app), the app clears it (goal reached, next
 * repeat), or a safety limit. "Manual" ringing (the alarm screen in the
 * app) rings until the app stops it.
 */
class RingService : Service() {

    private var player: MediaPlayer? = null
    private var playingSound: String? = "\u0000"
    private var vibrator: Vibrator? = null
    private val handler = Handler(Looper.getMainLooper())
    private var watchedId: Int? = null
    private var watchSince = 0L
    private var startedAt = 0L
    private var title = ""
    private var body = ""
    private var hasActions = false

    private val check = object : Runnable {
        override fun run() {
            val now = System.currentTimeMillis()
            if (now - startedAt > MAX_RING_MS) {
                stopSelf()
                return
            }
            val id = watchedId
            if (id != null) {
                val showing = isShowing(id)
                if (!showing && now - watchSince > GRACE_MS) {
                    stopSelf()
                    return
                }
                // The reminder may be posted just after we start: copy its
                // Done / Snooze buttons and tap action once it is there.
                if (showing && !hasActions) {
                    getSystemService(NotificationManager::class.java)
                        ?.notify(NOTIF_ID, buildNotification(id, title, body))
                }
            }
            handler.postDelayed(this, CHECK_MS)
        }
    }

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        if (intent?.action == ACTION_STOP) {
            stopSelf()
            return START_NOT_STICKY
        }
        val id = intent?.getIntExtra(EXTRA_ID, MANUAL) ?: MANUAL
        val sound = intent?.getStringExtra(EXTRA_SOUND)
        title = intent?.getStringExtra(EXTRA_TITLE) ?: ""
        body = intent?.getStringExtra(EXTRA_BODY) ?: ""
        if (!goForeground(buildNotification(id, title, body))) {
            stopSelf()
            return START_NOT_STICKY
        }
        current = this
        watchedId = if (id == MANUAL) null else id
        watchSince = System.currentTimeMillis()
        if (player == null) startedAt = watchSince
        if (player == null || sound != playingSound) startSound(sound)
        if (vibrator == null) startVibration()
        handler.removeCallbacks(check)
        handler.postDelayed(check, CHECK_MS)
        return START_NOT_STICKY
    }

    override fun onTimeout(startId: Int) {
        // shortService fallback reached its time limit.
        stopSelf()
    }

    override fun onDestroy() {
        handler.removeCallbacks(check)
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
        if (current === this) current = null
        super.onDestroy()
    }

    // --------------------------------------------------------------- sound

    private fun startSound(chosen: String?) {
        player?.release()
        player = null
        playingSound = chosen
        val candidates = listOfNotNull(
            chosen?.let { Uri.parse(it) },
            RingtoneManager.getActualDefaultRingtoneUri(this, RingtoneManager.TYPE_ALARM),
            RingtoneManager.getDefaultUri(RingtoneManager.TYPE_ALARM),
            RingtoneManager.getDefaultUri(RingtoneManager.TYPE_RINGTONE),
        )
        for (uri in candidates) {
            val p = MediaPlayer()
            try {
                p.setWakeMode(this, PowerManager.PARTIAL_WAKE_LOCK)
                p.setAudioAttributes(
                    AudioAttributes.Builder()
                        .setUsage(AudioAttributes.USAGE_ALARM)
                        .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION)
                        .build()
                )
                p.setDataSource(this, uri)
                p.isLooping = true
                p.prepare()
                p.start()
                player = p
                return
            } catch (_: Exception) {
                p.release()
            }
        }
    }

    private fun startVibration() {
        val v = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            (getSystemService(Context.VIBRATOR_MANAGER_SERVICE) as? VibratorManager)
                ?.defaultVibrator
        } else {
            @Suppress("DEPRECATION")
            getSystemService(Context.VIBRATOR_SERVICE) as? Vibrator
        } ?: return
        val pattern = longArrayOf(0, 800, 600)
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            v.vibrate(VibrationEffect.createWaveform(pattern, 0))
        } else {
            @Suppress("DEPRECATION")
            v.vibrate(pattern, 0)
        }
        vibrator = v
    }

    // -------------------------------------------------------- notification

    private fun isShowing(id: Int): Boolean = try {
        getSystemService(NotificationManager::class.java)
            ?.activeNotifications?.any { it.id == id } ?: false
    } catch (_: Exception) {
        true // cannot tell: keep ringing until the safety limit
    }

    private fun buildNotification(id: Int, title: String, body: String): Notification {
        val nm = getSystemService(NotificationManager::class.java)
        val manual = id == MANUAL
        val channel = if (manual) CHANNEL_QUIET else CHANNEL_ALARM
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            nm?.deleteNotificationChannel(OLD_CHANNEL)
            // Reminder rings: high importance (silent; the service plays the
            // tone) so the full-screen alarm can open over the lock screen.
            nm?.createNotificationChannel(
                NotificationChannel(
                    channel,
                    if (manual) CHANNEL_QUIET_NAME else CHANNEL_ALARM_NAME,
                    if (manual) NotificationManager.IMPORTANCE_LOW
                    else NotificationManager.IMPORTANCE_HIGH,
                ).apply {
                    setSound(null, null)
                    enableVibration(false)
                    lockscreenVisibility = Notification.VISIBILITY_PUBLIC
                }
            )
        }
        // Tapping opens the same screen as the reminder (Done / Snooze).
        val reminder = nm?.activeNotifications?.firstOrNull { it.id == id }?.notification
        val open = reminder?.contentIntent
            ?: packageManager.getLaunchIntentForPackage(packageName)?.let {
                PendingIntent.getActivity(this, 1, it, PendingIntent.FLAG_IMMUTABLE)
            }
        val icon = resources.getIdentifier("ic_stat_drop", "drawable", packageName)
            .takeIf { it != 0 } ?: applicationInfo.icon
        val b = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            Notification.Builder(this, channel)
        } else {
            @Suppress("DEPRECATION")
            Notification.Builder(this)
        }
        b.setSmallIcon(icon)
            .setContentTitle(title.ifEmpty { reminder?.extras?.getString(Notification.EXTRA_TITLE) ?: "" })
            .setContentText(body)
            .setCategory(Notification.CATEGORY_ALARM)
            .setOngoing(true)
            .setContentIntent(open)
            .setVisibility(Notification.VISIBILITY_PUBLIC)
        // The reminder's full-screen intent opens the alarm screen (Done /
        // Snooze) over the lock screen; offering it again here covers phones
        // that did not open it for the (silent) reminder notification.
        if (!manual) {
            (reminder?.fullScreenIntent ?: reminder?.contentIntent)?.let {
                b.setFullScreenIntent(it, true)
            }
        }
        reminder?.actions?.forEach { b.addAction(it) }
        hasActions = id == MANUAL || reminder != null
        return b.build()
    }

    private fun goForeground(n: Notification): Boolean {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE) {
            for (type in intArrayOf(
                ServiceInfo.FOREGROUND_SERVICE_TYPE_SYSTEM_EXEMPTED,
                ServiceInfo.FOREGROUND_SERVICE_TYPE_SHORT_SERVICE,
            )) {
                try {
                    startForeground(NOTIF_ID, n, type)
                    return true
                } catch (_: Exception) {
                }
            }
            return false
        }
        return try {
            startForeground(NOTIF_ID, n)
            true
        } catch (_: Exception) {
            false
        }
    }

    companion object {
        private const val ACTION_STOP = "com.hydratrack.hydra_ringer.STOP"
        private const val EXTRA_ID = "id"
        private const val EXTRA_SOUND = "sound"
        private const val EXTRA_TITLE = "title"
        private const val EXTRA_BODY = "body"
        private const val MANUAL = Int.MIN_VALUE
        private const val NOTIF_ID = 777001
        private const val OLD_CHANNEL = "hydration_ringing"
        private const val CHANNEL_ALARM = "hydration_ringing_alarm"
        private const val CHANNEL_ALARM_NAME = "Alarm ringing"
        private const val CHANNEL_QUIET = "hydration_ringing_quiet"
        private const val CHANNEL_QUIET_NAME = "Alarm screen open"
        private const val CHECK_MS = 1500L
        /** Time for the reminder notification itself to be posted. */
        private const val GRACE_MS = 6000L
        /** Like alarm clocks, never ring forever (repeats ring again). */
        private const val MAX_RING_MS = 30L * 60 * 1000

        @Volatile
        private var current: RingService? = null

        private fun start(c: Context, i: Intent) {
            try {
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                    c.startForegroundService(i)
                } else {
                    c.startService(i)
                }
            } catch (_: Exception) {
                // Not allowed right now: the notification still alerts.
            }
        }

        fun startForReminder(c: Context, e: RingEntry) = start(
            c,
            Intent(c, RingService::class.java)
                .putExtra(EXTRA_ID, e.id).putExtra(EXTRA_SOUND, e.sound)
                .putExtra(EXTRA_TITLE, e.title).putExtra(EXTRA_BODY, e.body),
        )

        fun startManual(c: Context, sound: String?, title: String) = start(
            c,
            Intent(c, RingService::class.java)
                .putExtra(EXTRA_SOUND, sound).putExtra(EXTRA_TITLE, title),
        )

        fun stop(c: Context) {
            if (current == null) return
            c.stopService(Intent(c, RingService::class.java))
        }
    }
}
