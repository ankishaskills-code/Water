package com.hydratrack.hydra_ringer

import android.app.AlarmManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.os.Build
import org.json.JSONObject

/** One scheduled ring; [id] equals the reminder notification id. */
data class RingEntry(
    val id: Int,
    val atMs: Long,
    val sound: String?,
    val title: String,
    val body: String,
) {
    fun toJson(): String = JSONObject()
        .put("id", id).put("at", atMs).put("sound", sound ?: JSONObject.NULL)
        .put("title", title).put("body", body).toString()

    companion object {
        fun fromJson(s: String): RingEntry? = try {
            val j = JSONObject(s)
            RingEntry(
                j.getInt("id"), j.getLong("at"),
                if (j.isNull("sound")) null else j.getString("sound"),
                j.optString("title"), j.optString("body"),
            )
        } catch (_: Exception) {
            null
        }
    }
}

/**
 * Exact alarms (fire in Doze, allowed to start the ringing service) that
 * fire together with the reminder notifications. Stored so
 * they can be restored after a reboot or an app update.
 */
object RingScheduler {
    private const val PREFS = "hydra_ringer"
    const val ACTION_FIRE = "com.hydratrack.hydra_ringer.FIRE"

    private fun prefs(c: Context) = c.getSharedPreferences(PREFS, Context.MODE_PRIVATE)

    fun canSchedule(c: Context): Boolean {
        val am = c.getSystemService(AlarmManager::class.java) ?: return false
        return Build.VERSION.SDK_INT < Build.VERSION_CODES.S || am.canScheduleExactAlarms()
    }

    fun entry(c: Context, id: Int): RingEntry? =
        prefs(c).getString(id.toString(), null)?.let { RingEntry.fromJson(it) }

    fun forget(c: Context, id: Int) {
        prefs(c).edit().remove(id.toString()).apply()
    }

    fun schedule(c: Context, e: RingEntry): Boolean {
        if (!canSchedule(c) || e.atMs <= System.currentTimeMillis()) return false
        prefs(c).edit().putString(e.id.toString(), e.toJson()).apply()
        return arm(c, e)
    }

    private fun arm(c: Context, e: RingEntry): Boolean {
        val am = c.getSystemService(AlarmManager::class.java) ?: return false
        // Exact and allowed in Doze, but NOT an "alarm clock": those take over
        // the phone's "next alarm" (status bar, lock screen, Clock tile) and
        // would hide the user's own wake-up alarm.
        return try {
            am.setExactAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, e.atMs, operation(c, e.id))
            true
        } catch (_: SecurityException) {
            false
        }
    }

    fun cancel(c: Context, id: Int) {
        forget(c, id)
        c.getSystemService(AlarmManager::class.java)?.cancel(operation(c, id))
    }

    /** After boot / update: alarms are gone, re-arm the future ones. */
    fun restoreAll(c: Context) {
        val now = System.currentTimeMillis()
        for ((key, value) in prefs(c).all) {
            val e = (value as? String)?.let { RingEntry.fromJson(it) }
            if (e == null || e.atMs <= now) {
                prefs(c).edit().remove(key).apply()
            } else {
                arm(c, e)
            }
        }
    }

    private fun operation(c: Context, id: Int): PendingIntent {
        val i = Intent(c, RingReceiver::class.java).setAction(ACTION_FIRE).putExtra("id", id)
        return PendingIntent.getBroadcast(
            c, id, i, PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT,
        )
    }
}
