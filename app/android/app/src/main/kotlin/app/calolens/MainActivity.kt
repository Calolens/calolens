package app.calolens

import android.app.UiModeManager
import android.content.res.Configuration
import android.graphics.Color
import android.graphics.drawable.ColorDrawable
import android.os.Build
import android.os.Bundle
import android.view.View
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File
import java.io.IOException

class MainActivity : FlutterActivity() {
    private var started = false

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        window.setBackgroundDrawable(canvas())
        drawBehindBars()
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "app.calolens/theme")
            .setMethodCallHandler { call, result ->
                if (call.method == "apply") {
                    applyTheme()
                    result.success(null)
                } else {
                    result.notImplemented()
                }
            }
    }

    /** Light or dark as chosen in Settings, or null to follow the phone. */
    private fun chosenNight(): Boolean? = try {
        when (File(filesDir, "theme").readText().trim()) {
            "dark" -> true
            "light" -> false
            else -> null
        }
    } catch (_: IOException) {
        null
    }

    private fun night(): Boolean = chosenNight() ?: (
        resources.configuration.uiMode and
            Configuration.UI_MODE_NIGHT_MASK == Configuration.UI_MODE_NIGHT_YES
        )

    /** The page colour, seen before the first frame and behind the keyboard. */
    private fun canvas() = ColorDrawable(if (night()) CANVAS_DARK else Color.WHITE)

    /**
     * From Android 12 on, the phone remembers the choice and uses it for the
     * start screen. Before that, the start screen follows the phone.
     */
    private fun applyTheme() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            getSystemService(UiModeManager::class.java).setApplicationNightMode(
                when (chosenNight()) {
                    true -> UiModeManager.MODE_NIGHT_YES
                    false -> UiModeManager.MODE_NIGHT_NO
                    null -> UiModeManager.MODE_NIGHT_AUTO
                },
            )
        }
        window.setBackgroundDrawable(canvas())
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
        var flags = LAYOUT_BEHIND_BARS
        if (!night()) {
            flags = flags or View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR or
                View.SYSTEM_UI_FLAG_LIGHT_NAVIGATION_BAR
        }
        window.decorView.systemUiVisibility = flags
    }

    private companion object {
        /** The same as the dark canvas in colors.xml and theme.dart. */
        val CANVAS_DARK = Color.rgb(0x0F, 0x12, 0x17)

        @Suppress("DEPRECATION")
        const val LAYOUT_BEHIND_BARS = View.SYSTEM_UI_FLAG_LAYOUT_STABLE or
            View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN or
            View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION
    }
}
