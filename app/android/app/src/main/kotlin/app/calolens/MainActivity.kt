package app.calolens

import android.content.res.Configuration
import android.graphics.Color
import android.os.Build
import android.os.Bundle
import android.view.View
import io.flutter.embedding.android.FlutterActivity

class MainActivity : FlutterActivity() {
    private var started = false

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        drawBehindBars()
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
        val night = resources.configuration.uiMode and
            Configuration.UI_MODE_NIGHT_MASK == Configuration.UI_MODE_NIGHT_YES
        var flags = LAYOUT_BEHIND_BARS
        if (!night) {
            flags = flags or View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR or
                View.SYSTEM_UI_FLAG_LIGHT_NAVIGATION_BAR
        }
        window.decorView.systemUiVisibility = flags
    }

    private companion object {
        @Suppress("DEPRECATION")
        const val LAYOUT_BEHIND_BARS = View.SYSTEM_UI_FLAG_LAYOUT_STABLE or
            View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN or
            View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION
    }
}
