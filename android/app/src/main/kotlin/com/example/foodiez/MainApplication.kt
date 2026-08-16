package com.example.foodiez

import android.app.Application
import com.yandex.mapkit.MapKitFactory

class MainApplication : Application() {

    override fun onCreate() {
        super.onCreate()

        MapKitFactory.setLocale("en_US")
        MapKitFactory.setApiKey("d37fd414-5954-4964-9838-8c8c97a08f7e")
    }
}