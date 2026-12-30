package com.sud3shi.levelupdaily

import android.app.Activity
import android.content.Context
import android.os.Build
import androidx.health.connect.client.HealthConnectClient
import androidx.health.connect.client.PermissionController
import androidx.health.connect.client.permission.HealthPermission
import androidx.health.connect.client.records.DistanceRecord
import androidx.health.connect.client.records.ExerciseSessionRecord
import androidx.health.connect.client.records.Record
import androidx.health.connect.client.records.StepsRecord
import androidx.health.connect.client.records.TotalCaloriesBurnedRecord
import androidx.health.connect.client.records.metadata.Metadata
import androidx.health.connect.client.units.Energy
import androidx.health.connect.client.units.Length
import java.time.Instant
import java.time.ZoneId

/** Copies finished sessions into Health Connect. It never reads anything back. */
class HealthSync(private val context: Context) {
    private val permissions = setOf(
        HealthPermission.getWritePermission(ExerciseSessionRecord::class),
        HealthPermission.getWritePermission(DistanceRecord::class),
        HealthPermission.getWritePermission(StepsRecord::class),
        HealthPermission.getWritePermission(TotalCaloriesBurnedRecord::class),
    )

    val isAvailable
        get() = HealthConnectClient.getSdkStatus(context) == HealthConnectClient.SDK_AVAILABLE

    private val client by lazy { HealthConnectClient.getOrCreate(context) }

    suspend fun hasPermission() =
        isAvailable && client.permissionController.getGrantedPermissions().containsAll(permissions)

    fun requestPermission(activity: Activity, code: Int) {
        // Part of Android itself since version 14, a separate app before that.
        if (Build.VERSION.SDK_INT >= 34) {
            activity.requestPermissions(permissions.toTypedArray(), code)
        } else {
            activity.startActivityForResult(
                PermissionController.createRequestPermissionResultContract()
                    .createIntent(activity, permissions),
                code,
            )
        }
    }

    /** Writing the same id again replaces the earlier copy, so nothing is doubled. */
    suspend fun write(sessions: List<Map<String, Any?>>) {
        if (!hasPermission()) return
        // Health Connect limits how many records one call may hold.
        sessions.flatMap(::recordsFor).chunked(500).forEach { client.insertRecords(it) }
    }

    suspend fun delete(id: String) {
        if (!hasPermission()) return
        for (type in listOf(
            ExerciseSessionRecord::class,
            DistanceRecord::class,
            StepsRecord::class,
            TotalCaloriesBurnedRecord::class,
        )) {
            client.deleteRecords(type, emptyList(), listOf(id))
        }
    }

    private fun recordsFor(session: Map<String, Any?>): List<Record> {
        val id = session["id"] as String
        val start = Instant.ofEpochMilli((session["start"] as Number).toLong())
        val end = Instant.ofEpochMilli((session["end"] as Number).toLong())
        if (!end.isAfter(start)) return emptyList()
        val zone = ZoneId.systemDefault().rules
        val from = zone.getOffset(start)
        val to = zone.getOffset(end)
        fun meta() = Metadata.manualEntry(clientRecordId = id)
        return buildList {
            add(
                ExerciseSessionRecord(
                    startTime = start,
                    startZoneOffset = from,
                    endTime = end,
                    endZoneOffset = to,
                    metadata = meta(),
                    exerciseType = exerciseType(session["type"] as String),
                    title = session["title"] as String,
                ),
            )
            (session["metres"] as Number?)?.let {
                add(DistanceRecord(start, from, end, to, Length.meters(it.toDouble()), meta()))
            }
            (session["steps"] as Number?)?.let {
                add(StepsRecord(start, from, end, to, it.toLong(), meta()))
            }
            (session["calories"] as Number?)?.let {
                add(
                    TotalCaloriesBurnedRecord(
                        start, from, end, to, Energy.kilocalories(it.toDouble()), meta(),
                    ),
                )
            }
        }
    }

    private fun exerciseType(type: String) = when (type) {
        "jogging" -> ExerciseSessionRecord.EXERCISE_TYPE_RUNNING
        "cycling" -> ExerciseSessionRecord.EXERCISE_TYPE_BIKING
        "football" -> ExerciseSessionRecord.EXERCISE_TYPE_SOCCER
        "cricket" -> ExerciseSessionRecord.EXERCISE_TYPE_CRICKET
        "badminton" -> ExerciseSessionRecord.EXERCISE_TYPE_BADMINTON
        "tennis" -> ExerciseSessionRecord.EXERCISE_TYPE_TENNIS
        "basketball" -> ExerciseSessionRecord.EXERCISE_TYPE_BASKETBALL
        "volleyball" -> ExerciseSessionRecord.EXERCISE_TYPE_VOLLEYBALL
        "tableTennis" -> ExerciseSessionRecord.EXERCISE_TYPE_TABLE_TENNIS
        "swimming" -> ExerciseSessionRecord.EXERCISE_TYPE_SWIMMING_POOL
        else -> ExerciseSessionRecord.EXERCISE_TYPE_OTHER_WORKOUT
    }
}
