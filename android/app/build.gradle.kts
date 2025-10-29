plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android") // use full Kotlin plugin id
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.untitled3"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    // ✅ Make sure both Java and Kotlin target the same JVM version
    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
        isCoreLibraryDesugaringEnabled = true
    }

    kotlinOptions {
        jvmTarget = "11"
    }

    defaultConfig {
        applicationId = "com.example.untitled3"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        getByName("release") {
            // For now, use debug signing so flutter run --release works
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}

// ✅ Dependencies
dependencies {
    // Required for modern Java (desugaring) features
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")

    // Kotlin standard library (safe to add)
    implementation("org.jetbrains.kotlin:kotlin-stdlib:1.9.24")
}
