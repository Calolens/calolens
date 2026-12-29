package app.calolens

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import com.dexterous.flutterlocalnotifications.ScheduledNotificationBootReceiver
import java.time.LocalDateTime
import java.time.ZoneId
import org.json.JSONArray

/**
 * Sets the reminders again after the phone was off or the app was updated.
 *
 * The plugin would also set those whose time has passed, and Android shows them
 * all at once. Nobody needs the lunch of yesterday, so they are left out.
 */
class BootReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        try {
            dropPassed(context)
        } catch (e: Exception) {
            // The plugin may store them in another way one day. Then all come.
        }
        ScheduledNotificationBootReceiver().onReceive(context, intent)
    }

    private fun dropPassed(context: Context) {
        val store = context.getSharedPreferences(STORE, Context.MODE_PRIVATE)
        val all = JSONArray(store.getString(STORE, null) ?: return)
        val now = System.currentTimeMillis()
        val kept = JSONArray()
        for (i in 0 until all.length()) {
            val one = all.getJSONObject(i)
            val at = LocalDateTime.parse(one.getString("scheduledDateTime"))
                .atZone(ZoneId.of(one.getString("timeZoneName")))
            if (at.toInstant().toEpochMilli() > now) kept.put(one)
        }
        // At once, because the plugin reads it next.
        store.edit().putString(STORE, kept.toString()).commit()
    }

    private companion object {
        /** The name that the plugin gives to its list. */
        const val STORE = "scheduled_notifications"
    }
}
