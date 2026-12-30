package com.sud3shi.levelupdaily

import android.Manifest
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.os.Build
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private var permissionResult: MethodChannel.Result? = null
    private var device: DeviceChannel? = null
    private var launchProfile = 0

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        launchProfile = intent.getIntExtra(PROFILE, 0)
        device = DeviceChannel(this, flutterEngine.dartExecutor.binaryMessenger) {
            launchProfile.takeIf { it != 0 }.also { launchProfile = 0 }
        }
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "levelup/tracking")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "requestPermissions" -> requestTracking(call, result)
                    "start" -> result.success(startTracking(call))
                    "stop" -> result.success(stopService(Intent(this, TrackingService::class.java)))
                    "setReading" -> {
                        TrackingService.running?.setReading(call.arguments as Boolean)
                        result.success(null)
                    }
                    "trackPath" -> result.success(
                        TrackingService.trackFile(this, call.arguments as Int).path,
                    )
                    else -> result.notImplemented()
                }
            }
    }

    override fun cleanUpFlutterEngine(flutterEngine: FlutterEngine) {
        device?.dispose()
        device = null
        super.cleanUpFlutterEngine(flutterEngine)
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        val profile = intent.getIntExtra(PROFILE, 0)
        if (profile != 0) device?.openProfile(profile)
    }

    @Deprecated("Flutter's activity does not support the newer result API")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        super.onActivityResult(requestCode, resultCode, data)
        device?.onActivityResult(requestCode, resultCode, data)
    }

    private fun requestTracking(call: MethodCall, result: MethodChannel.Result) {
        if (permissionResult != null) {
            result.error("busy", "A permission request is already open", null)
            return
        }
        val missing = buildList {
            if (call.argument<Boolean>("location") == true) {
                add(Manifest.permission.ACCESS_FINE_LOCATION)
                add(Manifest.permission.ACCESS_COARSE_LOCATION)
            }
            if (call.argument<Boolean>("steps") == true && Build.VERSION.SDK_INT >= 29) {
                add(Manifest.permission.ACTIVITY_RECOGNITION)
            }
            if (Build.VERSION.SDK_INT >= 33) add(Manifest.permission.POST_NOTIFICATIONS)
        }.filter { checkSelfPermission(it) != PackageManager.PERMISSION_GRANTED }
        if (missing.isEmpty()) {
            result.success(null)
            return
        }
        permissionResult = result
        requestPermissions(missing.toTypedArray(), PERMISSION_REQUEST)
    }

    override fun onRequestPermissionsResult(
        requestCode: Int,
        permissions: Array<String>,
        grantResults: IntArray,
    ) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        device?.onPermissionResult(
            requestCode,
            grantResults.firstOrNull() == PackageManager.PERMISSION_GRANTED,
        )
        if (requestCode == PERMISSION_REQUEST) {
            permissionResult?.success(null)
            permissionResult = null
        }
    }

    /** Returns which readings are possible. With neither, no service is started. */
    private fun startTracking(call: MethodCall): Map<String, Boolean> {
        val location = call.argument<Boolean>("location") == true && TrackingService.canLocate(this)
        val steps = call.argument<Boolean>("steps") == true && TrackingService.canCountSteps(this)
        if (location || steps) {
            startForegroundService(
                Intent(this, TrackingService::class.java)
                    .putExtra(TrackingService.SESSION, call.argument<Int>("session"))
                    .putExtra(TrackingService.LOCATION, location)
                    .putExtra(TrackingService.STEPS, steps)
                    .putExtra(TrackingService.READING, call.argument<Boolean>("reading") != false)
                    .putExtra(TrackingService.TITLE, call.argument<String>("title"))
                    .putExtra(TrackingService.CHANNEL_NAME, call.argument<String>("channelName"))
                    .putExtra(TrackingService.CLOCK_START, call.argument<Number>("clockStart")!!.toLong()),
            )
        }
        return mapOf("location" to location, "steps" to steps)
    }

    companion object {
        private const val PERMISSION_REQUEST = 41
        private const val PROFILE = "profile"

        /** [profile] 0 opens the app without switching profile. */
        fun openProfile(context: Context, profile: Int): Intent =
            Intent(context, MainActivity::class.java)
                .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_SINGLE_TOP)
                .putExtra(PROFILE, profile)
    }
}
