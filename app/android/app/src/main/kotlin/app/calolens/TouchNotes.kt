package app.calolens

import android.content.Context
import android.media.AudioAttributes
import android.os.Build
import android.os.VibrationAttributes
import android.os.VibrationEffect
import android.os.VibratorManager
import android.provider.Settings
import androidx.annotation.RequiresApi

/** Plays touch feedback as short notes of different pitch. */
class TouchNotes(private val context: Context) {
    /**
     * Each note is its name, its strength from 0 to 1 and the pause before it
     * in milliseconds. False when this phone cannot play them, so that the
     * caller can use the phone's own feedback.
     */
    fun play(notes: List<List<Any>>): Boolean =
        Build.VERSION.SDK_INT >= Build.VERSION_CODES.S && try {
            compose(notes)
        } catch (e: RuntimeException) {
            // Some phones promise more than their motor can do.
            false
        }

    @RequiresApi(Build.VERSION_CODES.S)
    private fun compose(notes: List<List<Any>>): Boolean {
        val vibrator = context.getSystemService(VibratorManager::class.java).defaultVibrator
        // The same answer for every pattern, so that they stay a family.
        if (!vibrator.areAllPrimitivesSupported(*NOTES.values.toIntArray())) return false
        val effect = VibrationEffect.startComposition()
        for ((name, strength, pause) in notes) {
            effect.addPrimitive(
                NOTES.getValue(name as String),
                (strength as Number).toFloat(),
                (pause as Number).toInt(),
            )
        }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            // Android leaves it out when touch feedback is off.
            vibrator.vibrate(
                effect.compose(),
                VibrationAttributes.createForUsage(VibrationAttributes.USAGE_TOUCH),
            )
        } else if (touchIsOn()) {
            @Suppress("DEPRECATION")
            vibrator.vibrate(
                effect.compose(),
                AudioAttributes.Builder()
                    .setUsage(AudioAttributes.USAGE_ASSISTANCE_SONIFICATION)
                    .build(),
            )
        }
        return true
    }

    @Suppress("DEPRECATION")
    private fun touchIsOn() = Settings.System.getInt(
        context.contentResolver,
        Settings.System.HAPTIC_FEEDBACK_ENABLED,
        1,
    ) != 0

    private companion object {
        @RequiresApi(Build.VERSION_CODES.S)
        val NOTES = mapOf(
            "thud" to VibrationEffect.Composition.PRIMITIVE_THUD,
            "low" to VibrationEffect.Composition.PRIMITIVE_LOW_TICK,
            "click" to VibrationEffect.Composition.PRIMITIVE_CLICK,
            "tick" to VibrationEffect.Composition.PRIMITIVE_TICK,
            "rise" to VibrationEffect.Composition.PRIMITIVE_QUICK_RISE,
            "fall" to VibrationEffect.Composition.PRIMITIVE_QUICK_FALL,
        )
    }
}
