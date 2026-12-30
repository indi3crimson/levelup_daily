package com.sud3shi.levelupdaily

import android.app.AlarmManager
import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import org.json.JSONArray

/** Shows the reminders Dart planned. They are kept so a reboot does not lose them. */
class ReminderReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        if (intent.action == Intent.ACTION_BOOT_COMPLETED ||
            intent.action == Intent.ACTION_MY_PACKAGE_REPLACED
        ) {
            schedule(context)
            return
        }
        cancel(context, intent.getIntExtra("id", 0))
        val manager = context.getSystemService(NotificationManager::class.java)
        val profile = intent.getIntExtra("profile", 0)
        val open = PendingIntent.getActivity(
            context,
            profile,
            MainActivity.openProfile(context, profile),
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT,
        )
        manager.createNotificationChannel(
            NotificationChannel(
                CHANNEL,
                store(context).getString("channelName", "Reminders"),
                NotificationManager.IMPORTANCE_DEFAULT,
            ),
        )
        manager.notify(
            100 + profile,
            Notification.Builder(context, CHANNEL)
                .setSmallIcon(R.drawable.ic_stat_track)
                .setContentTitle(intent.getStringExtra("title"))
                .setContentText(intent.getStringExtra("body"))
                .setContentIntent(open)
                .setAutoCancel(true)
                .build(),
        )
    }

    companion object {
        private const val CHANNEL = "reminders"

        private fun store(context: Context) =
            context.getSharedPreferences("reminders", Context.MODE_PRIVATE)

        /** [alarms] is a JSON list of {at, profile, title, body}. */
        fun replaceAll(context: Context, alarms: String, channelName: String) {
            val old = JSONArray(store(context).getString("alarms", "[]")).length()
            for (i in 0 until old) cancel(context, i)
            store(context).edit()
                .putString("alarms", alarms)
                .putString("channelName", channelName)
                .apply()
            schedule(context)
        }

        private fun schedule(context: Context) {
            val alarms = JSONArray(store(context).getString("alarms", "[]"))
            val manager = context.getSystemService(AlarmManager::class.java)
            for (i in 0 until alarms.length()) {
                val alarm = alarms.getJSONObject(i)
                val at = alarm.getLong("at")
                if (at <= System.currentTimeMillis()) continue
                val intent = Intent(context, ReminderReceiver::class.java)
                    .putExtra("id", i)
                    .putExtra("profile", alarm.getInt("profile"))
                    .putExtra("title", alarm.getString("title"))
                    .putExtra("body", alarm.getString("body"))
                // Exact alarms need a permission meant for clock apps. The first alarm is at most
                // ten minutes late but waits while the phone sleeps deeply. The second wakes it,
                // up to an hour late. Whichever fires first cancels the other.
                manager.setWindow(
                    AlarmManager.RTC_WAKEUP, at, 10 * 60 * 1000L, pending(context, 2 * i, intent),
                )
                manager.setAndAllowWhileIdle(
                    AlarmManager.RTC_WAKEUP, at, pending(context, 2 * i + 1, intent),
                )
            }
        }

        private fun cancel(context: Context, id: Int) {
            val manager = context.getSystemService(AlarmManager::class.java)
            val intent = Intent(context, ReminderReceiver::class.java)
            manager.cancel(pending(context, 2 * id, intent))
            manager.cancel(pending(context, 2 * id + 1, intent))
        }

        private fun pending(context: Context, code: Int, intent: Intent) = PendingIntent.getBroadcast(
            context,
            code,
            intent,
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT,
        )
    }
}
