plugins {
    id("com.android.application")
    // START: FlutterFire Configuration
    id("com.google.gms.google-services")
    // END: FlutterFire Configuration
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.todo_app_new"
    compileSdk = flutter.compileSdkVersion

    // Use the highest NDK required by plugins (firebase_core needs 27.x)
    ndkVersion = "27.0.12077973"

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        // applicationId should match your app id (can change if needed)
        applicationId = "com.example.todo_app_new"

        // firebase_core requires minSdk 23+
        minSdk = flutter.minSdkVersion

        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
        // If you need to add multiDex support in future:
        // multiDexEnabled = true
    }

    buildTypes {
        release {
            // TODO: Add your own signing config for the release build.
            // Signing with the debug keys for now, so `flutter run --release` works.
            signingConfig = signingConfigs.getByName("debug")
            // If you want to enable proguard / R8 for release:
            // isMinifyEnabled = true
            // proguardFiles(getDefaultProguardFile("proguard-android.txt"), "proguard-rules.pro")
        }
    }

    // Optional: packaging options or other Android-specific tweaks can go here
    // packagingOptions {
    //     resources.excludes.add("META-INF/DEPENDENCIES")
    // }
}
buildscript {
    repositories {
        google()
        mavenCentral()
    }
    dependencies {
        classpath("com.google.gms:google-services:4.3.15")    // ← مهم جداً
    }
}

flutter {
    source = "../.."
}

// NOTE:
// 1) Ensure the project-level build.gradle (android/build.gradle or build.gradle.kts) includes the Google services classpath:
//    For Groovy (android/build.gradle):
//      buildscript {
//        dependencies {
//          classpath 'com.google.gms:google-services:4.3.15' // or latest
//        }
//      }
//    If your project-level file is Kotlin DSL, add the corresponding plugin dependency to the plugins block or use the Gradle Portal coordinate.
//
// 2) Make sure you installed NDK 27.0.12077973 via Android Studio SDK Manager (NDK (Side by side) -> select version 27.0.12077973).
//
// 3) After saving this file run:
//      flutter clean
//      flutter pub get
//      flutter run
//
// 4) If you see an error about "google-services" (classpath or plugin not found), paste here the content of:
//      android/build.gradle  (project-level)
//    and I will add the exact classpath snippet or convert it for Kotlin-DSL if needed.
