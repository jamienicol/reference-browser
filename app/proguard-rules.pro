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
