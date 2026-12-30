package com.sud3shi.levelupdaily

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context
import android.widget.RemoteViews

/** Shows the active profile's streak and week. Tapping it opens that profile. */
class StreakWidget : AppWidgetProvider() {
    override fun onUpdate(context: Context, manager: AppWidgetManager, ids: IntArray) =
        manager.updateAppWidget(ids, render(context))

    companion object {
        private fun store(context: Context) =
            context.getSharedPreferences("widget", Context.MODE_PRIVATE)

        fun save(context: Context, data: Map<*, *>) {
            store(context).edit()
                .putInt("profile", data["profile"] as Int)
                .putInt("done", data["done"] as Int)
                .putInt("target", data["target"] as Int)
                .putString("emoji", data["emoji"] as String)
                .putString("name", data["name"] as String)
                .putString("streak", data["streak"] as String)
                .putString("week", data["week"] as String)
                .putString("action", data["action"] as String)
                .apply()
            AppWidgetManager.getInstance(context).updateAppWidget(
                ComponentName(context, StreakWidget::class.java),
                render(context),
            )
        }

        private fun render(context: Context): RemoteViews {
            val data = store(context)
            val profile = data.getInt("profile", 0)
            return RemoteViews(context.packageName, R.layout.streak_widget).apply {
                setTextViewText(R.id.widget_emoji, data.getString("emoji", "🏃"))
                setTextViewText(R.id.widget_name, data.getString("name", context.getString(R.string.app_name)))
                setTextViewText(R.id.widget_streak, data.getString("streak", ""))
                setTextViewText(R.id.widget_week, data.getString("week", ""))
                setTextViewText(R.id.widget_action, data.getString("action", context.getString(R.string.widget_open)))
                setProgressBar(R.id.widget_progress, data.getInt("target", 1).coerceAtLeast(1), data.getInt("done", 0), false)
                setOnClickPendingIntent(
                    R.id.widget_root,
                    PendingIntent.getActivity(
                        context,
                        -1,
                        MainActivity.openProfile(context, profile),
                        PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT,
                    ),
                )
            }
        }
    }
}
