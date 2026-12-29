package app.calolens

import android.app.Activity
import android.content.ContentResolver
import android.content.Context
import android.content.Intent
import android.content.pm.ShortcutInfo
import android.content.pm.ShortcutManager
import android.graphics.drawable.Icon
import android.net.Uri
import android.os.Bundle
import java.io.File
import kotlin.concurrent.thread

/**
 * What the app was opened for from outside: a way to log from its icon, or a
 * photo that was shared with it. It waits here until the app asks for it.
 *
 * Only the two activities below write here. What another app puts into an
 * intent for MainActivity is never read.
 */
object Doors {
    @Volatile
    private var waiting: Map<String, String>? = null

    /** Told when the app is running already. */
    var onOpen: (() -> Unit)? = null

    fun take(): Map<String, String>? = waiting.also { waiting = null }

    fun open(from: Activity, what: Map<String, String>?) {
        if (what != null) waiting = what
        from.startActivity(mainPage(from))
        onOpen?.invoke()
    }

    /** The app as it stands, or a new start. Never a second copy of it. */
    private fun mainPage(context: Context) = Intent(context, MainActivity::class.java)
        .setAction(Intent.ACTION_MAIN)
        .addCategory(Intent.CATEGORY_LAUNCHER)
        .addFlags(
            Intent.FLAG_ACTIVITY_NEW_TASK or
                Intent.FLAG_ACTIVITY_CLEAR_TOP or
                Intent.FLAG_ACTIVITY_SINGLE_TOP,
        )

    /** The ways that show when the app icon is held, with their names. */
    fun setWays(context: Context, ways: Map<String, String>) {
        val manager = context.getSystemService(ShortcutManager::class.java) ?: return
        manager.dynamicShortcuts = ways.entries.mapIndexedNotNull { i, (way, name) ->
            val icon = icons[way] ?: return@mapIndexedNotNull null
            ShortcutInfo.Builder(context, way)
                .setShortLabel(name)
                .setIcon(Icon.createWithResource(context, icon))
                .setRank(i)
                .setIntent(
                    Intent(context, WayActivity::class.java)
                        .setAction(Intent.ACTION_VIEW)
                        .putExtra(WAY, way),
                )
                .build()
        }
    }

    const val WAY = "way"

    val icons = mapOf(
        "photo" to R.drawable.ic_way_photo,
        "speak" to R.drawable.ic_way_speak,
        "scan" to R.drawable.ic_way_scan,
    )
}

/**
 * Opened from the app icon. Other apps cannot start it, so that none of them
 * can turn on the microphone or the camera of CaloLens.
 */
class WayActivity : Activity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        val way = intent.getStringExtra(Doors.WAY)
        Doors.open(this, if (way in Doors.icons) mapOf("way" to way!!) else null)
        finish()
    }
}

/** Takes a photo that another app shares, and leaves a copy for the app. */
class ShareActivity : Activity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        val photo = sharedPhoto()
        thread {
            val copy = photo?.let(::copyOf)
            runOnUiThread {
                Doors.open(this, mapOf("photo" to (copy?.path ?: "")))
                finish()
            }
        }
    }

    /**
     * Only a photo that the other app hands out itself. An address of a file,
     * or one of CaloLens, could lead to private files of this app.
     */
    private fun sharedPhoto(): Uri? {
        if (intent.action != Intent.ACTION_SEND) return null
        @Suppress("DEPRECATION")
        val uri = intent.getParcelableExtra<Uri>(Intent.EXTRA_STREAM) ?: return null
        val foreign = uri.scheme == ContentResolver.SCHEME_CONTENT &&
            uri.authority?.substringAfter('@')?.startsWith(packageName) == false
        return if (foreign) uri else null
    }

    private fun copyOf(uri: Uri): File? {
        val file = File(cacheDir, "shared.photo")
        return try {
            contentResolver.openInputStream(uri)!!.use { from ->
                file.outputStream().use { to ->
                    val part = ByteArray(64 * 1024)
                    var size = 0L
                    while (true) {
                        val n = from.read(part)
                        if (n < 0) break
                        size += n
                        check(size <= MAX_BYTES)
                        to.write(part, 0, n)
                    }
                }
            }
            file
        } catch (e: Exception) {
            file.delete()
            null
        }
    }

    private companion object {
        const val MAX_BYTES = 40L * 1024 * 1024
    }
}
