package com.sud3shi.levelupdaily

import android.app.Activity
import android.os.Bundle
import android.widget.ScrollView
import android.widget.TextView

/** Health Connect opens this to explain how health data is used. */
class PrivacyActivity : Activity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        val edge = (24 * resources.displayMetrics.density).toInt()
        setContentView(
            ScrollView(this).apply {
                fitsSystemWindows = true
                addView(
                    TextView(context).apply {
                        setText(R.string.health_privacy)
                        textSize = 17f
                        setPadding(edge, edge, edge, edge)
                    },
                )
            },
        )
    }
}
