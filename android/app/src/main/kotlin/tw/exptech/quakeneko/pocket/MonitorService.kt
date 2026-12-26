package tw.exptech.quakeneko.pocket

import android.annotation.SuppressLint
import android.app.ActivityManager
import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.app.Service
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.content.pm.ServiceInfo
import android.os.Build
import android.os.Handler
import android.os.IBinder
import android.os.Looper
import android.os.PowerManager
import android.provider.Settings
import android.util.Log
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel

private const val TAG = "MonitorService"

/** Never change it: the user's own choices for the notification are kept under it. */
private const val CHANNEL = "background_monitor"

/** Below zero, where no event's notification is (`LocalEventNotifier._idOf`). */
private const val NOTIFICATION = -1

private const val ACTION_STOP = "stop"

/** How often the service makes sure that its notification is still there. */
private const val CHECK_MS = 20_000L

/** What the notification says. The words are Dart's, which has the languages. */
class MonitorNotice(val title: String, val body: String, val stop: String, val channel: String)

/**
 * Keeps the process running, awake and on the network while the monitor runs, and says so in a
 * notification.
 *
 * It does no work itself. The monitor is the engine's, in this process, and
 * `lib/features/background/presentation/background_monitor.dart` starts and ends this with it. What
 * is decided here is the other half of that promise: the service ends as soon as nobody can see
 * its notification, and Dart then stops a monitor that is out of sight.
 */
class MonitorService : Service() {
    private var awake: PowerManager.WakeLock? = null
    private val handler = Handler(Looper.getMainLooper())
    private val check =
        object : Runnable {
            override fun run() {
                verify()
                if (awake != null) handler.postDelayed(this, CHECK_MS)
            }
        }
    private val blockChanged =
        object : BroadcastReceiver() {
            override fun onReceive(context: Context, intent: Intent) = verify()
        }

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        if (intent?.action == ACTION_STOP) plugin?.tell("stop") else show()
        // After the process died there is no monitor to stand for.
        return START_NOT_STICKY
    }

    /** The user swiped the app away. The process lives on, but nobody would hear of an alert. */
    override fun onTaskRemoved(rootIntent: Intent?) = end(null)

    override fun onDestroy() {
        if (awake != null) end(null)
        super.onDestroy()
    }

    /** Shows what is to be said now, and becomes a foreground service with it the first time. */
    fun show() {
        val notice = wanted ?: return end(null)
        val obstacle = obstacleOf(this)
        if (obstacle != null) return end(obstacle)
        if (awake != null) {
            // Not `startForeground` again: once the app is hidden that is a new start, which the
            // system refuses.
            manager.notify(NOTIFICATION, build(notice))
            // Again: after a hot restart, or with a new activity, Dart has yet to hear it.
            plugin?.tell("running")
            return
        }
        try {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE) {
                val type = ServiceInfo.FOREGROUND_SERVICE_TYPE_SPECIAL_USE
                startForeground(NOTIFICATION, build(notice), type)
            } else {
                startForeground(NOTIFICATION, build(notice))
            }
        } catch (error: RuntimeException) {
            // The app was hidden before the service got here.
            Log.w(TAG, "not allowed in the foreground", error)
            return end("refused")
        }
        begin()
    }

    // The user decides when it ends, not a clock.
    @SuppressLint("WakelockTimeout")
    private fun begin() {
        running = this
        awake =
            getSystemService(PowerManager::class.java)
                .newWakeLock(PowerManager.PARTIAL_WAKE_LOCK, "QuakeNeko:monitor")
                .apply { acquire() }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
            val filter =
                IntentFilter(NotificationManager.ACTION_APP_BLOCK_STATE_CHANGED).apply {
                    addAction(NotificationManager.ACTION_NOTIFICATION_CHANNEL_BLOCK_STATE_CHANGED)
                }
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
                registerReceiver(blockChanged, filter, RECEIVER_NOT_EXPORTED)
            } else {
                registerReceiver(blockChanged, filter)
            }
        }
        handler.postDelayed(check, CHECK_MS)
        plugin?.tell("running")
    }

    /**
     * Ends the service when its notification may not be seen any more, or when the system took it out
     * of the foreground, and puts the notification back when the user swiped it away, which Android 14
     * lets them do.
     */
    private fun verify() {
        if (awake == null) return
        val demoted =
            Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q &&
                foregroundServiceType == ServiceInfo.FOREGROUND_SERVICE_TYPE_NONE
        val obstacle = obstacleOf(this) ?: if (demoted) "refused" else null
        when {
            obstacle != null -> end(obstacle)
            manager.activeNotifications.none { it.id == NOTIFICATION } -> show()
        }
    }

    /** Takes the notification away and stops; `obstacle` says what made it, null when told to. */
    fun end(obstacle: String?) {
        awake?.let {
            it.release()
            handler.removeCallbacks(check)
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) unregisterReceiver(blockChanged)
        }
        awake = null
        if (running === this) running = null
        stopForeground(STOP_FOREGROUND_REMOVE)
        stopSelf()
        plugin?.tell("ended", obstacle)
    }

    private val manager
        get() = getSystemService(NotificationManager::class.java)

    private fun build(notice: MonitorNotice): Notification {
        val channel = NotificationChannel(CHANNEL, notice.channel, NotificationManager.IMPORTANCE_LOW)
        channel.setShowBadge(false)
        // Again each time: that is how a channel gets its name in another language.
        manager.createNotificationChannel(channel)
        val open = packageManager.getLaunchIntentForPackage(packageName)
        val builder =
            Notification.Builder(this, CHANNEL)
                .setSmallIcon(R.drawable.ic_notification)
                .setContentTitle(notice.title)
                .setContentText(notice.body)
                .setStyle(Notification.BigTextStyle().bigText(notice.body))
                .setCategory(Notification.CATEGORY_SERVICE)
                // Its own, or the system folds it up with the alerts and the button with it.
                .setGroup(CHANNEL)
                .setVisibility(Notification.VISIBILITY_PUBLIC)
                .setOngoing(true)
                .setOnlyAlertOnce(true)
                .setShowWhen(false)
                .setContentIntent(
                    PendingIntent.getActivity(this, 0, open, PendingIntent.FLAG_IMMUTABLE),
                )
                // Swiped away: it starts the service again, which shows it again.
                .setDeleteIntent(toSelf(null))
                .addAction(Notification.Action.Builder(null, notice.stop, toSelf(ACTION_STOP)).build())
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            // Android 12 would hide it for the first ten seconds.
            builder.setForegroundServiceBehavior(Notification.FOREGROUND_SERVICE_IMMEDIATE)
        }
        return builder.build()
    }

    private fun toSelf(action: String?): PendingIntent {
        val intent = Intent(this, MonitorService::class.java).setAction(action)
        return PendingIntent.getService(this, 0, intent, PendingIntent.FLAG_IMMUTABLE)
    }

    companion object {
        /** What Dart wants shown; null while the monitor does not run. */
        private var wanted: MonitorNotice? = null

        /** The service while its notification is there. */
        private var running: MonitorService? = null

        /** The way to Dart, while there is one. */
        private var plugin: BackgroundPlugin? = null

        /** Whether the monitor is to go on while the app is out of sight. */
        val isRunning
            get() = running != null

        internal fun attach(to: BackgroundPlugin) {
            plugin = to
        }

        /** Whether `from` is still the one: a new activity may start before the last one ends. */
        internal fun hears(from: BackgroundPlugin) = plugin === from

        internal fun detach(from: BackgroundPlugin) {
            if (plugin !== from) return
            plugin = null
            stop()
        }

        internal fun show(context: Context, notice: MonitorNotice) {
            wanted = notice
            running?.let { return it.show() }
            try {
                // Not `startForegroundService`: the app is on screen, or this is refused, and with
                // that call a service that is told to stop before it came up is a crash.
                context.startService(Intent(context, MonitorService::class.java))
            } catch (error: IllegalStateException) {
                Log.w(TAG, "not allowed to start", error)
                plugin?.tell("ended", "refused")
            }
        }

        internal fun stop() {
            wanted = null
            running?.end(null)
        }

        /**
         * What keeps the notification from being seen, or the service from running, by the names of
         * Dart's `BackgroundObstacle`; null when nothing does.
         */
        internal fun obstacleOf(context: Context): String? {
            val manager = context.getSystemService(NotificationManager::class.java)
            val channel = manager.getNotificationChannel(CHANNEL)
            val activities = context.getSystemService(ActivityManager::class.java)
            return when {
                !manager.areNotificationsEnabled() -> "blocked"
                channel?.importance == NotificationManager.IMPORTANCE_NONE -> "blocked"
                Build.VERSION.SDK_INT >= Build.VERSION_CODES.P &&
                    activities.isBackgroundRestricted -> "restricted"
                else -> null
            }
        }
    }
}

/**
 * The channel `qnp/background` between the service and Dart. The service ends with the Flutter
 * engine: the monitor's page is gone then.
 */
class BackgroundPlugin : FlutterPlugin, MethodChannel.MethodCallHandler {
    private var channel: MethodChannel? = null
    private lateinit var context: Context

    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        context = binding.applicationContext
        channel =
            MethodChannel(binding.binaryMessenger, "qnp/background").also {
                it.setMethodCallHandler(this)
            }
        MonitorService.attach(this)
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        MonitorService.detach(this)
        channel?.setMethodCallHandler(null)
        channel = null
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        fun text(name: String) = call.argument<String>(name).orEmpty()
        if (!MonitorService.hears(this)) return result.success(null)
        when (call.method) {
            "show" -> {
                val notice = MonitorNotice(text("title"), text("body"), text("stop"), text("channel"))
                MonitorService.show(context, notice)
                result.success(null)
            }
            "stop" -> {
                MonitorService.stop()
                result.success(null)
            }
            "obstacle" -> result.success(MonitorService.obstacleOf(context))
            "settings" -> {
                val page =
                    Intent(Settings.ACTION_APP_NOTIFICATION_SETTINGS)
                        .putExtra(Settings.EXTRA_APP_PACKAGE, context.packageName)
                        .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                context.startActivity(page)
                result.success(null)
            }
            else -> result.notImplemented()
        }
    }

    internal fun tell(event: String, detail: String? = null) {
        channel?.invokeMethod(event, detail)
    }
}
