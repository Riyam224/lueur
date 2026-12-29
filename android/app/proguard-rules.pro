# Firebase / Google Play services and AndroidX (@Keep) ship their own consumer
# rules inside their AARs, so no blanket keeps are needed for them here.
#
# Broad rules such as `-keep class com.google.firebase.** { *; }` stop R8 from
# shrinking and optimizing everything under that package, which is what the
# Play Console "Improve your app's memory and performance with R8
# optimization" recommendation points at. Keep this file as small as possible.
-dontwarn com.google.firebase.**
-dontwarn com.google.android.gms.**

# Sentry — also ships consumer rules, but native crash-handling code
# specifically benefits from an explicit keep rule since it's invoked
# via JNI, which R8 can't trace automatically.
# TODO(r8): try removing after a release-build smoke test (see R8 notes).
-keep class io.sentry.** { *; }
-dontwarn io.sentry.**

# Flutter's own embedding — Flutter's Java/Kotlin host code is invoked from
# native engine code that R8 can't see.
# TODO(r8): try removing after a release-build smoke test (see R8 notes).
-keep class io.flutter.**  { *; }

# Play Core (used by Flutter's deferred components / split install support)
-dontwarn com.google.android.play.core.**
