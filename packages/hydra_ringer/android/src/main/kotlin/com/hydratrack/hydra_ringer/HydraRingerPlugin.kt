package com.hydratrack.hydra_ringer

import android.content.Context
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel

/**
 * Registered in every Flutter engine (UI and the notification-action
 * background isolate), so reminders can be scheduled and cancelled from
 * either.
 */
class HydraRingerPlugin : FlutterPlugin, MethodChannel.MethodCallHandler {
    private lateinit var channel: MethodChannel
    private lateinit var context: Context

    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        context = binding.applicationContext
        channel = MethodChannel(binding.binaryMessenger, "hydra_ringer")
        channel.setMethodCallHandler(this)
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        channel.setMethodCallHandler(null)
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        try {
            when (call.method) {
                "canRing" -> result.success(RingScheduler.canSchedule(context))
                "schedule" -> result.success(
                    RingScheduler.schedule(
                        context,
                        RingEntry(
                            id = call.argument<Int>("id")!!,
                            atMs = (call.argument<Number>("atMs")!!).toLong(),
                            sound = call.argument<String>("sound"),
                            title = call.argument<String>("title") ?: "",
                            body = call.argument<String>("body") ?: "",
                        ),
                    )
                )
                "cancel" -> {
                    RingScheduler.cancel(context, call.argument<Int>("id")!!)
                    result.success(null)
                }
                "ringNow" -> {
                    RingService.startManual(
                        context,
                        call.argument<String>("sound"),
                        call.argument<String>("title") ?: "",
                    )
                    result.success(null)
                }
                "stop" -> {
                    RingService.stop(context)
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        } catch (e: Exception) {
            result.error("ringer", e.message, null)
        }
    }
}
