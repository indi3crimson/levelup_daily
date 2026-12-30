package com.sud3shi.levelupdaily

import android.Manifest
import android.annotation.SuppressLint
import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.app.Service
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.content.pm.ServiceInfo
import android.hardware.Sensor
import android.hardware.SensorEvent
import android.hardware.SensorEventListener
import android.hardware.SensorManager
import android.location.Location
import android.location.LocationListener
import android.location.LocationManager
import android.os.Build
import android.os.Bundle
import android.os.IBinder
import android.os.PowerManager
import android.util.Log
import java.io.File
import java.io.FileWriter

/**
 * Logs GPS fixes and step counts for one session while the screen is off.
 *
 * Each reading is one line, flushed at once, so a crash loses at most the last one:
 *   S,ms                  tracking (re)started; nothing is measured across this line
 *   L,ms,lat,lon,accuracy
 *   C,ms,steps since boot
 */
class TrackingService : Service(), LocationListener, SensorEventListener {
    private var writer: FileWriter? = null
    private var wakeLock: PowerManager.WakeLock? = null
    private var sessionId = NONE
    private var wantsLocation = false
    private var wantsSteps = false
    private var reading = false

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        if (intent == null) {
            stopSelf()
            return START_NOT_STICKY
        }
        val location = intent.getBooleanExtra(LOCATION, false) && canLocate(this)
        val steps = intent.getBooleanExtra(STEPS, false) && canCountSteps(this)
        try {
            enterForeground(intent, location, steps)
        } catch (e: RuntimeException) {
            // Android refuses location services restarted from the background.
            // The app starts tracking again when it is next opened.
            Log.w(TAG, "Could not enter the foreground", e)
            stopSelf()
            return START_NOT_STICKY
        }
        val id = intent.getIntExtra(SESSION, NONE)
        if (id != sessionId) {
            close()
            sessionId = id
            wantsLocation = location
            wantsSteps = steps
            open()
            running = this
        }
        setReading(intent.getBooleanExtra(READING, true))
        return START_REDELIVER_INTENT
    }

    private fun enterForeground(intent: Intent, location: Boolean, steps: Boolean) {
        val manager = getSystemService(NotificationManager::class.java)
        manager.createNotificationChannel(
            NotificationChannel(
                CHANNEL,
                intent.getStringExtra(CHANNEL_NAME),
                NotificationManager.IMPORTANCE_LOW,
            ),
        )
        val open = PendingIntent.getActivity(
            this,
            0,
            Intent(this, MainActivity::class.java).addFlags(Intent.FLAG_ACTIVITY_SINGLE_TOP),
            PendingIntent.FLAG_IMMUTABLE,
        )
        val notification = Notification.Builder(this, CHANNEL)
            .setSmallIcon(R.drawable.ic_stat_track)
            .setContentTitle(intent.getStringExtra(TITLE))
            .setContentIntent(open)
            .setOngoing(true)
            .setUsesChronometer(true)
            .setWhen(intent.getLongExtra(CLOCK_START, System.currentTimeMillis()))
            .build()

        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.Q) {
            startForeground(NOTIFICATION, notification)
            return
        }
        var type = 0
        if (location) type = type or ServiceInfo.FOREGROUND_SERVICE_TYPE_LOCATION
        if (steps && Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE) {
            type = type or ServiceInfo.FOREGROUND_SERVICE_TYPE_HEALTH
        }
        startForeground(NOTIFICATION, notification, type)
    }

    private fun open() {
        writer = FileWriter(trackFile(this, sessionId), true)
        wakeLock = getSystemService(PowerManager::class.java)
            .newWakeLock(PowerManager.PARTIAL_WAKE_LOCK, "levelup:tracking")
            .apply { acquire(MAX_SESSION_MS) }
    }

    /**
     * Routines switch readings off between moving steps. The service stays in the
     * foreground, because Android would not let it start again with the screen off.
     */
    fun setReading(on: Boolean) {
        if (on == reading) return
        reading = on
        write("S,${System.currentTimeMillis()}")
        if (on) startReadings() else stopReadings()
    }

    @SuppressLint("MissingPermission") // Both flags already include the permission check.
    private fun startReadings() {
        if (wantsLocation) {
            val manager = getSystemService(LocationManager::class.java)
            if (LocationManager.GPS_PROVIDER in manager.allProviders) {
                manager.requestLocationUpdates(LocationManager.GPS_PROVIDER, 1000L, 0f, this)
            }
        }
        if (wantsSteps) {
            val manager = getSystemService(SensorManager::class.java)
            manager.getDefaultSensor(Sensor.TYPE_STEP_COUNTER)?.let {
                manager.registerListener(this, it, SensorManager.SENSOR_DELAY_NORMAL)
            }
        }
    }

    private fun stopReadings() {
        getSystemService(LocationManager::class.java).removeUpdates(this)
        getSystemService(SensorManager::class.java).unregisterListener(this)
    }

    private fun close() {
        stopReadings()
        reading = false
        writer?.close()
        writer = null
        wakeLock?.let { if (it.isHeld) it.release() }
        wakeLock = null
    }

    override fun onLocationChanged(l: Location) =
        write("L,${System.currentTimeMillis()},${l.latitude},${l.longitude},${l.accuracy}")

    override fun onSensorChanged(event: SensorEvent) =
        write("C,${System.currentTimeMillis()},${event.values[0].toLong()}")

    private fun write(line: String) {
        writer?.apply {
            write("$line\n")
            flush()
        }
    }

    override fun onDestroy() {
        close()
        if (running === this) running = null
        super.onDestroy()
    }

    override fun onAccuracyChanged(sensor: Sensor?, accuracy: Int) = Unit

    // Android 8 to 10 call these and crash if they are missing.
    override fun onProviderEnabled(provider: String) = Unit
    override fun onProviderDisabled(provider: String) = Unit

    @Deprecated("Only called before Android 10")
    override fun onStatusChanged(provider: String?, status: Int, extras: Bundle?) = Unit

    companion object {
        private const val TAG = "TrackingService"
        private const val CHANNEL = "tracking"
        private const val NOTIFICATION = 1
        private const val MAX_SESSION_MS = 24 * 60 * 60 * 1000L
        private const val NONE = Int.MIN_VALUE

        /** Same process as the app, so it can be called directly. */
        @SuppressLint("StaticFieldLeak") // Cleared in onDestroy.
        var running: TrackingService? = null
            private set

        const val SESSION = "session"
        const val READING = "reading"
        const val LOCATION = "location"
        const val STEPS = "steps"
        const val TITLE = "title"
        const val CHANNEL_NAME = "channelName"
        const val CLOCK_START = "clockStart"

        fun trackFile(context: Context, id: Int) =
            File(File(context.filesDir, "tracks").apply { mkdirs() }, "$id.csv")

        fun canLocate(context: Context) = context.checkSelfPermission(
            Manifest.permission.ACCESS_FINE_LOCATION,
        ) == PackageManager.PERMISSION_GRANTED

        fun canCountSteps(context: Context) = Build.VERSION.SDK_INT < Build.VERSION_CODES.Q ||
            context.checkSelfPermission(Manifest.permission.ACTIVITY_RECOGNITION) ==
            PackageManager.PERMISSION_GRANTED
    }
}
