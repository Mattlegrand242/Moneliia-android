package com.moneliia

import android.content.Intent
import android.net.Uri
import android.os.Bundle
import androidx.appcompat.app.AppCompatActivity

class MainActivity : AppCompatActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_main)

        // Connect button to open Vigie
        findViewById<Button>(R.id.button_access_vigie).setOnClickListener {
            openVigie()
        }
    }

    fun openVigie() {
        val intent = Intent(Intent.ACTION_VIEW, Uri.parse("https://moneliia.tech"))
        startActivity(intent)
    }
}