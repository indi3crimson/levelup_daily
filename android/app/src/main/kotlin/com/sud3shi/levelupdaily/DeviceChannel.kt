package com.sud3shi.levelupdaily

import android.Manifest
import android.app.Activity
import android.content.Intent
import android.content.pm.PackageManager
import android.os.Build
import android.os.VibrationEffect
import android.os.Vibrator
import android.speech.tts.TextToSpeech
import android.util.Log
import android.view.WindowManager
import androidx.core.content.FileProvider
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.io.File
import java.io.IOException
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.cancel
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext

/** Phone features Dart cannot reach: voice, files, sharing, alarms, widget and Health Connect. */
class DeviceChannel(
    private val activity: Activity,
    messenger: BinaryMessenger,
    private val takeLaunchProfile: () -> Int?,
) {
    private val channel = MethodChannel(messenger, "levelup/device")
    private val scope = CoroutineScope(SupervisorJob() + Dispatchers.Main)
    private val health = HealthSync(activity)
    private var voice: TextToSpeech? = null
    private var voiceReady = false
    private var waitingToSpeak: String? = null

    private var pending: MethodChannel.Result? = null
    private var textToSave: String? = null

    init {
        channel.setMethodCallHandler(::handle)
    }

    fun openProfile(id: Int) = channel.invokeMethod("openProfile", id)

    fun dispose() {
        channel.setMethodCallHandler(null)
        voice?.shutdown()
        scope.cancel()
    }

    private fun handle(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "takeLaunchProfile" -> result.success(takeLaunchProfile())
            "speak" -> {
                speak(call.arguments as String)
                result.success(null)
            }
            "vibrate" -> {
                activity.getSystemService(Vibrator::class.java).vibrate(
                    VibrationEffect.createOneShot(
                        (call.arguments as Int).toLong(),
                        VibrationEffect.DEFAULT_AMPLITUDE,
                    ),
                )
                result.success(null)
            }
            "keepScreenOn" -> {
                val flag = WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON
                if (call.arguments as Boolean) activity.window.addFlags(flag)
                else activity.window.clearFlags(flag)
                result.success(null)
            }
            "saveText" -> waitFor(result) {
                textToSave = call.argument<String>("text")
                activity.startActivityForResult(
                    Intent(Intent.ACTION_CREATE_DOCUMENT)
                        .addCategory(Intent.CATEGORY_OPENABLE)
                        .setType(call.argument<String>("mime"))
                        .putExtra(Intent.EXTRA_TITLE, call.argument<String>("name")),
                    SAVE,
                )
            }
            "openText" -> waitFor(result) {
                activity.startActivityForResult(
                    // Some file apps label JSON files as plain or unknown.
                    Intent(Intent.ACTION_OPEN_DOCUMENT)
                        .addCategory(Intent.CATEGORY_OPENABLE)
                        .setType("*/*"),
                    OPEN,
                )
            }
            "shareImage" -> {
                shareImage(call.argument<ByteArray>("png")!!, call.argument<String>("text")!!)
                result.success(null)
            }
            "requestNotifications" -> {
                if (Build.VERSION.SDK_INT < 33 || activity.checkSelfPermission(
                        Manifest.permission.POST_NOTIFICATIONS,
                    ) == PackageManager.PERMISSION_GRANTED
                ) {
                    result.success(true)
                } else {
                    waitFor(result) {
                        activity.requestPermissions(
                            arrayOf(Manifest.permission.POST_NOTIFICATIONS),
                            NOTIFICATIONS,
                        )
                    }
                }
            }
            "setAlarms" -> {
                ReminderReceiver.replaceAll(
                    activity,
                    call.argument<String>("alarms")!!,
                    call.argument<String>("channelName")!!,
                )
                result.success(null)
            }
            "setWidget" -> {
                StreakWidget.save(activity, call.arguments as Map<*, *>)
                result.success(null)
            }
            "healthAvailable" -> result.success(health.isAvailable)
            "healthConnect" -> scope.launch {
                try {
                    if (health.hasPermission()) result.success(true)
                    else waitFor(result) {
                        health.requestPermission(activity, HEALTH)
                    }
                } catch (e: Exception) {
                    fail(result, e)
                }
            }
            "healthWrite" -> scope.launch {
                try {
                    @Suppress("UNCHECKED_CAST")
                    health.write(call.arguments as List<Map<String, Any?>>)
                    result.success(null)
                } catch (e: Exception) {
                    fail(result, e)
                }
            }
            "healthDelete" -> scope.launch {
                try {
                    health.delete(call.arguments as String)
                    result.success(null)
                } catch (e: Exception) {
                    fail(result, e)
                }
            }
            else -> result.notImplemented()
        }
    }

    private fun fail(result: MethodChannel.Result, e: Exception) {
        Log.w("DeviceChannel", "Health Connect failed", e)
        result.error("health", "Health Connect failed", null)
    }

    /** Only one system screen can be open at a time. */
    private fun waitFor(result: MethodChannel.Result, open: () -> Unit) {
        if (pending != null) {
            result.error("busy", "Another system screen is already open", null)
            return
        }
        pending = result
        try {
            open()
        } catch (e: RuntimeException) {
            pending = null
            Log.w("DeviceChannel", "Could not open the system screen", e)
            result.error("unavailable", "This phone has no app for that", null)
        }
    }

    private fun finish(value: Any?) {
        pending?.success(value)
        pending = null
    }

    private fun finishHealth() = scope.launch {
        finish(runCatching { health.hasPermission() }.getOrDefault(false))
    }

    fun onPermissionResult(requestCode: Int, granted: Boolean) {
        if (requestCode == NOTIFICATIONS) finish(granted)
        if (requestCode == HEALTH) finishHealth()
    }

    fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        if (requestCode == HEALTH) {
            finishHealth()
            return
        }
        if (requestCode != SAVE && requestCode != OPEN) return
        val uri = data?.data
        val text = textToSave
        textToSave = null
        if (resultCode != Activity.RESULT_OK || uri == null) {
            finish(if (requestCode == SAVE) false else null)
            return
        }
        scope.launch {
            try {
                val answer: Any? = withContext(Dispatchers.IO) {
                    val files = activity.contentResolver
                    if (requestCode == SAVE) {
                        files.openOutputStream(uri, "wt")!!.use { it.write(text!!.toByteArray()) }
                        true
                    } else {
                        files.openInputStream(uri)!!.use { String(it.readBytes()) }
                    }
                }
                finish(answer)
            } catch (e: Exception) {
                if (e !is IOException && e !is RuntimeException) throw e
                pending?.error("file", "The file could not be read or written", null)
                pending = null
            } catch (e: OutOfMemoryError) {
                pending?.error("file", "The file is too large", null)
                pending = null
            }
        }
    }

    private fun speak(text: String) {
        val ready = voice
        if (ready != null) {
            if (voiceReady) ready.speak(text, TextToSpeech.QUEUE_ADD, null, "cue")
            else waitingToSpeak = text
            return
        }
        waitingToSpeak = text
        voice = TextToSpeech(activity.applicationContext) { status ->
            voiceReady = status == TextToSpeech.SUCCESS
            if (voiceReady) waitingToSpeak?.let {
                voice?.speak(it, TextToSpeech.QUEUE_ADD, null, "cue")
            }
            waitingToSpeak = null
        }
    }

    private fun shareImage(png: ByteArray, text: String) {
        val file = File(File(activity.cacheDir, "shared").apply { mkdirs() }, "levelup.png")
        file.writeBytes(png)
        val uri = FileProvider.getUriForFile(activity, "${activity.packageName}.files", file)
        val send = Intent(Intent.ACTION_SEND)
            .setType("image/png")
            .putExtra(Intent.EXTRA_STREAM, uri)
            .putExtra(Intent.EXTRA_TEXT, text)
            .addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
        send.clipData = android.content.ClipData.newRawUri(null, uri)
        activity.startActivity(Intent.createChooser(send, null))
    }

    private companion object {
        const val SAVE = 51
        const val OPEN = 52
        const val NOTIFICATIONS = 53
        const val HEALTH = 54
    }
}
