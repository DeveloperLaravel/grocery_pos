plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.grocery_pos"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        applicationId = providers.environmentVariable("GROCERY_APPLICATION_ID")
            .getOrElse("com.example.grocery_pos")
        manifestPlaceholders["storeLabel"] =
            if (applicationId == "com.example.grocery_pos.activationtest") "متجري - اختبار التفعيل" else "متجري"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    val releaseStore = providers.environmentVariable("GROCERY_KEYSTORE").orNull
    signingConfigs {
        if (releaseStore != null) {
            create("production") {
                storeFile = file(releaseStore)
                storePassword = providers.environmentVariable("GROCERY_STORE_PASSWORD").get()
                keyAlias = providers.environmentVariable("GROCERY_KEY_ALIAS").get()
                keyPassword = providers.environmentVariable("GROCERY_KEY_PASSWORD").get()
            }
        }
    }
    buildTypes {
        release {
            signingConfig = signingConfigs.findByName("production")
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}
