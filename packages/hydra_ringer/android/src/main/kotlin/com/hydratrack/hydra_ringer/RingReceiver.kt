package com.hydratrack.hydra_ringer

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent

/** Fires at reminder time and starts the ringing service. */
class RingReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        if (intent.action != RingScheduler.ACTION_FIRE) return
        val id = intent.getIntExtra("id", Int.MIN_VALUE)
        val e = RingScheduler.entry(context, id) ?: return
        RingScheduler.forget(context, id)
        RingService.startForReminder(context, e)
    }
}

class RingBootReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        RingScheduler.restoreAll(context)
    }
}
