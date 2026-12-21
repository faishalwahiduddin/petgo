# Flutter engine & plugins
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.** { *; }
-keep class io.flutter.util.** { *; }
-keep class io.flutter.view.** { *; }
-keep class io.flutter.** { *; }
-keep class io.flutter.plugins.** { *; }
-dontwarn io.flutter.embedding.**

# Keep app classes (widgets, receivers, helpers)
-keep class id.faishal.** { *; }

# MediaPipe / TFLite / ML Kit optional references
-dontwarn com.google.mediapipe.**
-dontwarn com.google.mlkit.**
-dontwarn org.tensorflow.**
