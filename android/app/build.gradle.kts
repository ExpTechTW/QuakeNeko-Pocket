import java.io.FileInputStream
import java.util.Properties

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// Release signing is read from android/key.properties (kept out of version control;
// supplied locally or by CI). Falls back to debug signing when absent.
val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(FileInputStream(keystorePropertiesFile))
}

android {
    namespace = "tw.exptech.quakeneko.pocket"
    // Above Flutter's own: flutter_local_notifications and androidx.core compile
    // against 37. Only targetSdk opts in to new behaviour, and it stays Flutter's.
    compileSdk = 37
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
        // flutter_local_notifications does not build without it.
        isCoreLibraryDesugaringEnabled = true
    }

    defaultConfig {
        applicationId = "tw.exptech.quakeneko.pocket"
        minSdk = 26
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName

        // Only arm64-v8a and armeabi-v7a. x86_64 is not built for.
        ndk {
            abiFilters.addAll(listOf("arm64-v8a", "armeabi-v7a"))
        }

        // `flutter build apk --target-platform` arrives as -Ptarget-platform.
        // The Flutter plugin then sets abiFilters to every ABI it knows, so a
        // plugin AAR still packs the others into an APK that flag asked to
        // keep to one. Override only when the property is set, and only to
        // one of the two ABIs above.
        val targetPlatform = findProperty("target-platform") as? String
        if (!targetPlatform.isNullOrEmpty()) {
            val abiByPlatform =
                mapOf(
                    "android-arm" to "armeabi-v7a",
                    "android-arm64" to "arm64-v8a",
                )
            ndk {
                abiFilters.clear()
                for (name in targetPlatform.split(',')) {
                    abiFilters +=
                        abiByPlatform[name]
                            ?: error("Unknown target-platform '$name'")
                }
            }
        }
    }

    signingConfigs {
        create("release") {
            if (keystorePropertiesFile.exists()) {
                keyAlias = keystoreProperties["keyAlias"] as String
                keyPassword = keystoreProperties["keyPassword"] as String
                storeFile = (keystoreProperties["storeFile"] as String?)?.let { file(it) }
                storePassword = keystoreProperties["storePassword"] as String
            }
        }
    }

    buildTypes {
        release {
            signingConfig =
                if (keystorePropertiesFile.exists()) {
                    signingConfigs.getByName("release")
                } else {
                    signingConfigs.getByName("debug")
                }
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

dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.5")
    // MainActivity starts MapLibre before the map plugin does. The plugin does
    // not hand its SDK on, so this is the same artifact and version as in its
    // `android/build.gradle`. Gradle packs the newer of the two for both.
    implementation("org.maplibre.gl:android-sdk-opengl:13.5.0")
}
