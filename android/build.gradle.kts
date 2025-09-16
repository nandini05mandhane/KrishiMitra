// android/app/build.gradle.kts (App-level)

plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
    // Add Firebase Google Services plugin
    id("com.google.gms.google-services")
}

android {
    namespace = "com.example.yourapp" // replace with your package name
    compileSdk = 34

    defaultConfig {
        applicationId = "com.example.yourapp" // must match Firebase package name
        minSdk = 23
        targetSdk = 34
        versionCode = 1
        versionName = "1.0"
    }

    buildTypes {
        release {
            isMinifyEnabled = false
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro"
            )
        }
    }
}

dependencies {
    implementation("org.jetbrains.kotlin:kotlin-stdlib:1.9.22")

    // Firebase BOM (Bill of Materials)
    implementation(platform("com.google.firebase:firebase-bom:33.5.1"))

    // Firebase dependencies (add what you need)
    implementation("com.google.firebase:firebase-analytics")
    implementation("com.google.firebase:firebase-auth")
    implementation("com.google.firebase:firebase-firestore")
    implementation("com.google.firebase:firebase-storage")
}
