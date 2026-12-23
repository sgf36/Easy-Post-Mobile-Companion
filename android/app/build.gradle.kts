import java.util.Properties
import java.io.FileInputStream

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// Release signing is driven by android/key.properties, which CI writes from
// secrets (ANDROID_KEYSTORE_BASE64 + passwords). When it is absent — local dev
// or a CI run without the secrets — the release build falls back to the debug
// key so `flutter build` still succeeds (just not Play-uploadable).
val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
val hasReleaseSigning = keystorePropertiesFile.exists()
if (hasReleaseSigning) {
    keystoreProperties.load(FileInputStream(keystorePropertiesFile))
}

android {
    namespace = "com.spencerfields.easypost_mobile_companion"
    // flutter_secure_storage requires compileSdk 37 (Flutter's default is 36).
    compileSdk = 37
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        // applicationId is per flavour: phone keeps the live Play listing,
        // tablet is a separate listing named Easy-Post for Tablets.
        // mobile_scanner + flutter_secure_storage both support 21+.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
        // Empty in builds without the key, which then draw the fallback map.
        manifestPlaceholders["googleMapsKey"] = System.getenv("GOOGLE_MAPS_KEY") ?: ""
    }

    flavorDimensions += "form"
    productFlavors {
        // Launcher names live in src/<flavour>/res/values/strings.xml.
        // AGP 9 disables resValues by default, so they are not set here.
        create("phone") {
            dimension = "form"
            applicationId = "com.spencerfields.easypostmobilecompanion"
        }
        create("tablet") {
            dimension = "form"
            applicationId = "com.spencerfields.easypostfortablets"
        }
    }

    signingConfigs {
        if (hasReleaseSigning) {
            create("release") {
                keyAlias = keystoreProperties["keyAlias"] as String
                keyPassword = keystoreProperties["keyPassword"] as String
                storeFile = (keystoreProperties["storeFile"] as String?)?.let { file(it) }
                storePassword = keystoreProperties["storePassword"] as String
            }
        }
    }

    buildTypes {
        release {
            signingConfig = if (hasReleaseSigning) {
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

// integration_test is a dev dependency. Flutter still writes it into
// GeneratedPluginRegistrant.java, and a release compile then fails because
// that plugin is not on the release classpath.
tasks.configureEach {
    if (name.startsWith("compile") && name.contains("Java")) {
        doFirst {
            val registrant = file("src/main/java/io/flutter/plugins/GeneratedPluginRegistrant.java")
            if (!registrant.exists()) return@doFirst
            val original = registrant.readText()
            val stripped = original.replace(
                Regex(
                    "\\s*try \\{\\s*flutterEngine\\.getPlugins\\(\\)\\.add\\(new dev\\.flutter\\.plugins\\.integration_test\\.IntegrationTestPlugin\\(\\)\\);\\s*\\} catch \\(Exception e\\) \\{\\s*Log\\.e\\(TAG, \"Error registering plugin integration_test[^\"]*\", e\\);\\s*\\}"
                ),
                "\n"
            )
            if (stripped != original) {
                registrant.writeText(stripped)
            }
        }
    }
}

dependencies {
    implementation("com.google.android.gms:play-services-maps:19.2.0")
}
