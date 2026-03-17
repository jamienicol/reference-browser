# Add project specific ProGuard rules here.
# You can control the set of applied configuration files using the
# proguardFiles setting in build.gradle.
#
# For more details, see
#   https://developer.android.com/topic/performance/app-optimization/enable-app-optimization

# Uncomment this to preserve the line number information for
# debugging stack traces.
#-keepattributes SourceFile,LineNumberTable

# If you keep the line number information, uncomment this to
# hide the original source file name.
#-renamesourcefileattribute SourceFile

# BrowserApplication is loaded reflectively from SplitApplication via the
# browser split's class loader. Keep the class name and its constructor/onCreate.
-keep class org.mozilla.reference.browser.BrowserApplication {
    <init>(android.content.Context);
    void onCreate();
}

# R class fields are referenced by both the base and browser feature APKs.
# Prevent R8 from inlining/optimising them, which can cause "Compilation
# failed to complete" errors when the same library R class appears in both
# the base and feature module class inputs.
-keepclassmembers class **.R$* {
    public static <fields>;
}
