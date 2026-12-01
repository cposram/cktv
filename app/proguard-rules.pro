# Keep WebView JavaScript interface and MainActivity
-keepclassmembers class com.cposram.cloudktv.MainActivity {
    public *;
}
-keepclassmembers class * {
    @android.webkit.JavascriptInterface <methods>;
}
-keepattributes *Annotation*
