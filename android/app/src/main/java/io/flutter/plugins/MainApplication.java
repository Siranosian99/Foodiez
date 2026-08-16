package io.flutter.plugins;

import android.app.Application;

import com.yandex.mapkit.MapKitFactory;

public class MainApplication extends Application {
    @Override
    public void onCreate() {
        super.onCreate();
        MapKitFactory.setLocale("en_US");
        MapKitFactory.setApiKey("d37fd414-5954-4964-9838-8c8c97a08f7e");
    }
}