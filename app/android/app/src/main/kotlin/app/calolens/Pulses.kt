package app.calolens

import kotlin.math.roundToInt

/**
 * The notes as plain pulses, for phones on which the notes of Android were not
 * felt. Android gives no error then, so the app cannot find out by itself.
 *
 * A pulse has no pitch. A deep note is longer instead, and a high one shorter.
 */
object Pulses {
    /** Touches were missing on a Galaxy S26 and present on a Pixel 10. */
    fun fit(maker: String): Boolean = maker.equals("samsung", ignoreCase = true)

    /**
     * Each note is its name, its strength from 0 to 1 and the pause before it
     * in milliseconds. The answer is a line of milliseconds, each with its
     * strength from 0 to 255.
     */
    fun of(notes: List<Triple<String, Float, Long>>): List<Pair<Long, Int>> = buildList {
        for ((name, strength, pause) in notes) {
            // Two notes without a pause would be felt as one.
            val before = if (isEmpty()) pause else maxOf(pause, GAP)
            if (before > 0) add(before to 0)
            for ((time, share) in SHAPES.getValue(name)) {
                // The softest one can still be felt.
                val level = SOFTEST + (1 - SOFTEST) * strength.coerceIn(0f, 1f) * share
                add(time to (level * 255).roundToInt())
            }
        }
    }

    private const val GAP = 30L
    private const val SOFTEST = 0.4f

    private val SHAPES = mapOf(
        "thud" to listOf(40L to 1f),
        "low" to listOf(28L to 0.8f),
        "click" to listOf(20L to 1f),
        "tick" to listOf(14L to 1f),
        "rise" to listOf(14L to 0.1f, 14L to 0.5f, 16L to 1f),
        "fall" to listOf(16L to 1f, 14L to 0.5f, 14L to 0.1f),
    )
}
