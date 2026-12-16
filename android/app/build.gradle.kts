import java.util.Properties
import java.io.FileInputStream

import com.android.build.api.variant.FilterConfiguration

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(FileInputStream(keystorePropertiesFile))
}

android {
    namespace = "com.dmouayad.my_quran"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = "29.0.14206865"

    compileOptions {
            sourceCompatibility = JavaVersion.VERSION_17
            targetCompatibility = JavaVersion.VERSION_17
        }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.dmouayad.my_quran"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }
    signingConfigs {
        create("release") {
            if (keystorePropertiesFile.exists()) {
                keyAlias = keystoreProperties["keyAlias"] as String
                keyPassword = keystoreProperties["keyPassword"] as String
                storeFile = file(keystoreProperties["storeFile"] as String)
                storePassword = keystoreProperties["storePassword"] as String
            }
        }
    }

    dependenciesInfo {
        // Disables dependency metadata when building APKs.
        includeInApk = false
        // Disables dependency metadata when building Android App Bundles.
        includeInBundle = false
    }

    buildTypes {
        getByName("release") {
            signingConfig = signingConfigs.getByName("release")
            isMinifyEnabled = true
            isShrinkResources = true
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro",
            )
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

// Per-ABI version codes and output names (new androidComponents variant
// API; the legacy ApplicationVariant API was removed in AGP 9).
//
// versionCode scheme: base * 10 + abiCode (x86_64=1, armeabi-v7a=2,
// arm64-v8a=3) — this is what the release workflow's file names,
// fastlane/metadata changelogs (<code>.txt) and F-Droid mapping expect.
// Registered after the Flutter plugin's own onVariants callback, so this
// overrides the ABI * 1000 + base codes Flutter 3.50 would otherwise set
// for --split-per-abi builds.
androidComponents {
    onVariants { variant ->
        variant.outputs.forEach { output ->
            val abi = output.filters
                .firstOrNull { it.filterType == FilterConfiguration.FilterType.ABI }
                ?.identifier
            val abiVersionCode = when (abi) {
                "x86_64" -> 1
                "armeabi-v7a" -> 2
                "arm64-v8a" -> 3
                else -> 0
            }
            // No flavors/product-flavor version codes in this app, so the
            // base code/name are the pubspec ones Flutter exposes.
            val versionCode = flutter.versionCode * 10 + abiVersionCode
            output.versionCode.set(versionCode)
            output.outputFileName.set(
                "MyQuran-v${flutter.versionName}" +
                    "-${abi ?: "universal"}-$versionCode-${variant.buildType}.apk"
            )
        }
    }
}
