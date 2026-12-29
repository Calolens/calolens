package app.calolens

import android.content.ActivityNotFoundException
import android.content.Intent
import android.graphics.Color
import android.graphics.drawable.ColorDrawable
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.provider.Settings
import android.view.View
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private var started = false

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        // The page colour, seen before the first frame and behind the keyboard.
        window.setBackgroundDrawable(ColorDrawable(getColor(R.color.canvas)))
        drawBehindBars()
    }

    // Any app may start this activity. What it puts into the call must not
    // choose the page, because some pages start the microphone or the camera.
    override fun getInitialRoute(): String = "/"

    override fun shouldHandleDeeplinking(): Boolean = false

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val touch = TouchNotes(this)
        val channel =
            MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "app.calolens/phone")
        Doors.onOpen = { channel.invokeMethod("opened", null) }
        channel.setMethodCallHandler { call, result ->
            when (call.method) {
                "openSettings" -> {
                    openSettings()
                    result.success(null)
                }
                "allowExactTimes" -> {
                    allowExactTimes()
                    result.success(null)
                }
                "takeOpened" -> result.success(Doors.take())
                "setWays" -> {
                    Doors.setWays(this, call.arguments()!!)
                    result.success(null)
                }
                "feel" -> result.success(touch.play(call.arguments()!!))
                else -> result.notImplemented()
            }
        }
    }

    override fun cleanUpFlutterEngine(flutterEngine: FlutterEngine) {
        Doors.onOpen = null
        super.cleanUpFlutterEngine(flutterEngine)
    }

    /** Opens this app's page in the phone's settings, or the settings themselves. */
    private fun openSettings() {
        val page = Intent(
            Settings.ACTION_APPLICATION_DETAILS_SETTINGS,
            Uri.fromParts("package", packageName, null),
        )
        try {
            startActivity(page)
        } catch (e: ActivityNotFoundException) {
            startActivity(Intent(Settings.ACTION_SETTINGS))
        }
    }

    /**
     * Opens the page where this app may be allowed to show a message at an
     * exact second. A phone without that page has the app's own page.
     */
    private fun allowExactTimes() {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.S) return
        val page = Intent(
            Settings.ACTION_REQUEST_SCHEDULE_EXACT_ALARM,
            Uri.fromParts("package", packageName, null),
        )
        try {
            startActivity(page)
        } catch (e: ActivityNotFoundException) {
            openSettings()
        }
    }

    @Suppress("DEPRECATION")
    override fun onPostResume() {
        // Flutter goes back to its own layout here, each time the app returns.
        super.onPostResume()
        if (started) {
            // Dart has set the icon colours by now, so keep those.
            val view = window.decorView
            view.systemUiVisibility = view.systemUiVisibility or LAYOUT_BEHIND_BARS
        } else {
            drawBehindBars()
        }
        started = true
    }

    /**
     * The app draws behind the phone's bars. Asking for that here, and not
     * from Dart, keeps the bars from flashing grey or black while the app
     * starts.
     */
    @Suppress("DEPRECATION")
    private fun drawBehindBars() {
        window.statusBarColor = Color.TRANSPARENT
        window.navigationBarColor = Color.TRANSPARENT
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            window.isNavigationBarContrastEnforced = false
        }
        window.decorView.systemUiVisibility = LAYOUT_BEHIND_BARS or
            View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR or
            View.SYSTEM_UI_FLAG_LIGHT_NAVIGATION_BAR
    }

    private companion object {
        @Suppress("DEPRECATION")
        const val LAYOUT_BEHIND_BARS = View.SYSTEM_UI_FLAG_LAYOUT_STABLE or
            View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN or
            View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION
    }
}
