package tw.exptech.quakeneko.pocket

import android.app.Activity
import android.content.ActivityNotFoundException
import android.content.ClipData
import android.content.Context
import android.content.Intent
import android.database.Cursor
import android.net.Uri
import android.provider.DocumentsContract
import android.provider.DocumentsContract.Document
import android.provider.OpenableColumns
import android.view.DragEvent
import android.view.View
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.embedding.engine.plugins.activity.ActivityAware
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.PluginRegistry.ActivityResultListener
import java.io.File
import java.io.FileNotFoundException
import java.io.InputStream
import java.nio.ByteBuffer
import java.nio.CharBuffer
import java.util.UUID
import kotlin.concurrent.thread

/**
 * Files that come from other apps: dragged onto the page, or in a folder the user picks.
 *
 * The other side of `lib/shared/files/file_intake.dart`. It copies them into a folder of the cache
 * and gives Dart the paths: Android opens the originals to this app only for a moment, and the
 * engine reads a path. Dart deletes each folder when it is done with it.
 */
class FileIntake :
    FlutterPlugin,
    MethodChannel.MethodCallHandler,
    ActivityAware,
    ActivityResultListener,
    View.OnDragListener {
    private lateinit var context: Context
    private lateinit var channel: MethodChannel
    private var limits: IntakeLimits? = null
    private var activity: ActivityPluginBinding? = null
    private var drops = 0
    private var picking: MethodChannel.Result? = null

    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        context = binding.applicationContext
        channel = MethodChannel(binding.binaryMessenger, "qnp/files")
        channel.setMethodCallHandler(this)
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        channel.setMethodCallHandler(null)
    }

    override fun onAttachedToActivity(binding: ActivityPluginBinding) {
        activity = binding
        binding.addActivityResultListener(this)
        // The page's view comes after this. The first time Dart calls start once it runs; an engine
        // that outlives its activity does not call again.
        if (limits != null) binding.activity.window.decorView.post(::watch)
    }

    override fun onReattachedToActivityForConfigChanges(binding: ActivityPluginBinding) =
        onAttachedToActivity(binding)

    override fun onDetachedFromActivityForConfigChanges() = onDetachedFromActivity()

    override fun onDetachedFromActivity() {
        activity?.removeActivityResultListener(this)
        activity = null
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "start" -> {
                limits =
                    IntakeLimits(
                        files = call.argument<Number>("maxFiles")?.toInt() ?: 0,
                        bytes = call.argument<Number>("maxBytes")?.toLong() ?: 0,
                        depth = call.argument<Number>("maxDepth")?.toInt() ?: 0,
                    )
                IntakeCopy.deleteLeftovers(context)
                watch()
                result.success(null)
            }
            "pickFolder" -> pickFolder(result)
            else -> result.notImplemented()
        }
    }

    private fun watch() {
        activity?.activity?.findViewById<View>(FlutterActivity.FLUTTER_VIEW_ID)
            ?.setOnDragListener(this)
    }

    // Dragged files

    override fun onDrag(view: View, event: DragEvent): Boolean {
        val density = view.resources.displayMetrics.density
        val place = mapOf("x" to event.x / density, "y" to event.y / density)
        when (event.action) {
            // What is dragged cannot be seen yet, only its types, and a text file has the type of a
            // piece of text. A drag of this app's own (selected text) carries no files.
            DragEvent.ACTION_DRAG_STARTED -> return event.localState == null
            DragEvent.ACTION_DRAG_LOCATION -> channel.invokeMethod("drag", place)
            DragEvent.ACTION_DRAG_EXITED, DragEvent.ACTION_DRAG_ENDED ->
                channel.invokeMethod("leave", null)
            DragEvent.ACTION_DROP -> return drop(event, place)
        }
        return true
    }

    private fun drop(event: DragEvent, place: Map<String, Float>): Boolean {
        val activity = activity?.activity ?: return false
        val limits = limits ?: return false
        val uris = event.clipData?.uris().orEmpty()
        val id = ++drops
        val copy = IntakeCopy(context, limits)
        // Only during the drop does Android give this out. It opens the files until it is released.
        val permissions = activity.requestDragAndDropPermissions(event)
        channel.invokeMethod(
            "drop",
            place + ("id" to id),
            object : MethodChannel.Result {
                override fun success(answer: Any?) {
                    if (answer != true) copy.cancel()
                }

                override fun error(code: String, message: String?, details: Any?) = copy.cancel()

                override fun notImplemented() = copy.cancel()
            },
        )
        thread(name = "file-intake") {
            uris.forEachIndexed { number, uri -> copy.take(uri, number) }
            val failure = copy.finish()
            activity.runOnUiThread {
                permissions?.release()
                if (failure == null) {
                    channel.invokeMethod("received", copy.files() + ("id" to id))
                } else {
                    channel.invokeMethod(
                        "failed",
                        mapOf("id" to id, "code" to failure.code, "message" to failure.message),
                    )
                }
            }
        }
        return true
    }

    private fun ClipData.uris(): List<Uri> = (0 until itemCount).mapNotNull { getItemAt(it).uri }

    // A picked folder

    private fun pickFolder(result: MethodChannel.Result) {
        val activity = activity?.activity
        if (activity == null || picking != null) {
            result.error("failed", "no page to open the picker over", null)
            return
        }
        try {
            activity.startActivityForResult(Intent(Intent.ACTION_OPEN_DOCUMENT_TREE), PICK_FOLDER)
            picking = result
        } catch (error: ActivityNotFoundException) {
            result.error("failed", error.message, null)
        }
    }

    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?): Boolean {
        if (requestCode != PICK_FOLDER) return false
        val result = picking ?: return true
        picking = null
        val activity = activity?.activity
        val limits = limits
        val tree = data?.data
        if (resultCode != Activity.RESULT_OK || tree == null || activity == null || limits == null) {
            result.success(null)
            return true
        }
        val copy = IntakeCopy(context, limits, textOnly = true)
        thread(name = "file-intake") {
            copy.takeFolder(tree)
            val failure = copy.finish()
            activity.runOnUiThread {
                if (failure == null) {
                    result.success(copy.files())
                } else {
                    result.error(failure.code, failure.message, null)
                }
            }
        }
        return true
    }

    private companion object {
        /** Told apart from the requests of the plugins, which use other numbers. */
        const val PICK_FOLDER = 0x514E
    }
}

/** The most one drag or one folder may bring. */
class IntakeLimits(val files: Int, val bytes: Long, val depth: Int)

/** Why nothing of a drag or a folder is taken. */
class IntakeFailure(val code: String, override val message: String) : Exception(message)

/**
 * The copies of one drag or one picked folder, in a folder of their own.
 *
 * What another app gives is not trusted. Its names are made safe before they are part of a path, an
 * address that leads back into this app is refused, and what is copied is counted while it is
 * copied: a size that a file states can be wrong. Too much ends the whole of it, so that nobody
 * takes half a folder for all of it.
 *
 * With [textOnly], a file that is not text leaves an empty one with its name: the engine counts the
 * files of a folder and reads no response from this one, whole or empty.
 *
 * Every call but [cancel] is on the one thread that copies.
 */
class IntakeCopy(
    private val context: Context,
    private val limits: IntakeLimits,
    private val textOnly: Boolean = false,
) {
    private val folder = File(File(root(context), run), UUID.randomUUID().toString())
    private val paths = mutableListOf<String>()
    private val unread = mutableListOf<Map<String, Any>>()
    private var files = 0
    private var folders = 0
    private var bytes = 0L
    private var failure: IntakeFailure? = null

    @Volatile private var cancelled = false

    /** Nobody wants them. */
    fun cancel() {
        cancelled = true
    }

    /** What it holds, for Dart. */
    fun files(): Map<String, Any> =
        mapOf("folder" to folder.path, "paths" to paths, "unread" to unread)

    /** After the last file: why nothing is taken, if so. A copy that failed leaves nothing behind. */
    fun finish(): IntakeFailure? {
        if (failure != null) folder.deleteRecursively()
        return failure
    }

    /** Copies the file at [uri], which another app gave as its [number]th. */
    fun take(uri: Uri, number: Int) {
        val document = attempt(uri.lastPathSegment.orEmpty()) { describe(uri) } ?: return
        attempt(document.name, document.isFolder) {
            // An app gives a dragged folder without the right to look into it.
            if (document.isFolder) throw FileNotFoundException("a folder")
            val target = File(place(number), safeName(document.name))
            copyFile(uri, target)
            paths += target.path
        }
    }

    /** Copies the folder at [tree], which the user picked. */
    fun takeFolder(tree: Uri) {
        val id = DocumentsContract.getTreeDocumentId(tree)
        val uri = DocumentsContract.buildDocumentUriUsingTree(tree, id)
        val document = attempt(id) { describe(uri) } ?: return
        attempt(document.name, isFolder = true) {
            val target = File(place(0), safeName(document.name))
            copyFolder(tree, id, target, depth = 0)
            paths += target.path
        }
    }

    /** What [work] gives. What fails for one file is said about that file, and the rest go on. */
    private fun <T> attempt(name: String, isFolder: Boolean = false, work: () -> T): T? {
        if (failure != null) return null
        try {
            return work()
        } catch (error: IntakeFailure) {
            failure = error
        } catch (error: Exception) {
            // The other app's provider answers, and it may throw whatever it likes.
            unread +=
                mapOf(
                    "name" to safeName(name),
                    "why" to (error.message ?: error.javaClass.simpleName),
                    "folder" to isFolder,
                )
        }
        return null
    }

    private fun place(number: Int): File = File(folder, "$number").apply { mkdirs() }

    private fun copyFolder(tree: Uri, id: String, target: File, depth: Int) {
        // A provider can put a folder into itself.
        folders += 1
        if (folders > limits.files) throw tooMuch()
        target.mkdirs()
        if (depth == limits.depth) return
        val names = mutableSetOf<String>()
        for (entry in children(tree, id).sortedBy { it.name }) {
            if (entry.name.startsWith(".")) continue
            val copy = File(target, freeName(safeName(entry.name), names))
            attempt(entry.name, entry.isFolder) {
                if (entry.isFolder) {
                    copyFolder(tree, entry.id, copy, depth + 1)
                } else {
                    copyFile(DocumentsContract.buildDocumentUriUsingTree(tree, entry.id), copy)
                }
            }
            failure?.let { throw it }
        }
    }

    private fun copyFile(uri: Uri, target: File) {
        count(files = 1)
        val input =
            context.contentResolver.openInputStream(uri) ?: throw FileNotFoundException("no content")
        input.use {
            val head = it.readHead()
            target.createNewFile()
            if (textOnly && !looksLikeText(head)) return
            try {
                target.outputStream().use { output ->
                    count(bytes = head.size)
                    output.write(head)
                    val chunk = ByteArray(1 shl 16)
                    while (true) {
                        val size = it.read(chunk)
                        if (size < 0) break
                        count(bytes = size)
                        output.write(chunk, 0, size)
                    }
                }
            } catch (error: Exception) {
                // Half a file reads like a whole one that is broken.
                target.delete()
                throw error
            }
        }
    }

    private fun InputStream.readHead(): ByteArray {
        val head = ByteArray(HEAD_SIZE)
        var size = 0
        while (size < head.size) {
            val more = read(head, size, head.size - size)
            if (more < 0) break
            size += more
        }
        return head.copyOf(size)
    }

    private fun count(files: Int = 0, bytes: Int = 0) {
        if (cancelled) throw IntakeFailure("cancelled", "cancelled")
        this.files += files
        this.bytes += bytes
        if (this.files > limits.files || this.bytes > limits.bytes) throw tooMuch()
    }

    private fun tooMuch() = IntakeFailure("too_much", "too many or too large files")

    private class Entry(val id: String, val name: String, val isFolder: Boolean)

    /** The name and kind of the file at [uri], as the app that owns it says. */
    private fun describe(uri: Uri): Entry {
        if (!isForeign(uri)) throw SecurityException("not a file of another app")
        val resolver = context.contentResolver
        val name =
            resolver.query(uri, arrayOf(OpenableColumns.DISPLAY_NAME), null, null, null)?.use {
                if (it.moveToFirst()) it.text(0) else null
            }
        val isFolder = resolver.getType(uri) == Document.MIME_TYPE_DIR
        return Entry("", name ?: uri.lastPathSegment.orEmpty(), isFolder)
    }

    /**
     * Whether [uri] is a file of another app. This app may open everything of its own, so an address
     * of its own provider, or a `file:` one, would let another app choose which of them is read.
     */
    private fun isForeign(uri: Uri): Boolean {
        if (uri.scheme != "content") return false
        // `10@authority` names the same provider for another user of the device.
        val authority = uri.authority?.substringAfterLast('@') ?: return false
        val provider = context.packageManager.resolveContentProvider(authority, 0)
        return provider?.packageName != context.packageName
    }

    private fun children(tree: Uri, id: String): List<Entry> {
        val columns =
            arrayOf(Document.COLUMN_DOCUMENT_ID, Document.COLUMN_DISPLAY_NAME, Document.COLUMN_MIME_TYPE)
        val uri = DocumentsContract.buildChildDocumentsUriUsingTree(tree, id)
        val cursor =
            context.contentResolver.query(uri, columns, null, null, null)
                ?: throw FileNotFoundException("no list of files")
        return cursor.use {
            buildList {
                while (it.moveToNext()) {
                    val child = it.text(0) ?: continue
                    add(Entry(child, it.text(1) ?: child, it.text(2) == Document.MIME_TYPE_DIR))
                }
            }
        }
    }

    private fun Cursor.text(column: Int): String? =
        if (column < columnCount) getString(column) else null

    companion object {
        /** Copies of a run that ended are in another folder than this run's. */
        private val run = UUID.randomUUID().toString()

        /** What the engine reads of a file to tell what it is. */
        private const val HEAD_SIZE = 8 * 1024

        private fun root(context: Context) = File(context.cacheDir, "intake")

        fun deleteLeftovers(context: Context) {
            thread(name = "file-intake-clean") {
                root(context).listFiles()?.filter { it.name != run }?.forEach { it.deleteRecursively() }
            }
        }

        /**
         * Whether a file that begins with [head] can be a response file: they are all UTF-8 text.
         * The head may end inside a character.
         */
        internal fun looksLikeText(head: ByteArray): Boolean =
            !Charsets.UTF_8.newDecoder()
                .decode(ByteBuffer.wrap(head), CharBuffer.allocate(head.size), false)
                .isError

        /**
         * [given] as the name of a file here: one part of a path, visible, with nothing in it that
         * is not drawn, and short enough for the disk. The end of the name is kept, because it often
         * says what the file is.
         */
        internal fun safeName(given: String): String {
            val points = given.codePoints().toArray().takeLast(200)
            var name =
                points
                    .joinToString("") {
                        val unsafe = it in SEPARATORS || Character.getType(it).toByte() in UNDRAWN
                        if (unsafe) "_" else String(Character.toChars(it))
                    }
                    .trimStart('.', ' ')
            while (name.toByteArray().size > 200) {
                name = name.substring(Character.charCount(name.codePointAt(0)))
            }
            return name.ifEmpty { "file" }
        }

        private val SEPARATORS = setOf('/'.code, '\\'.code, ':'.code)

        private val UNDRAWN =
            setOf(
                Character.CONTROL,
                Character.FORMAT,
                Character.LINE_SEPARATOR,
                Character.PARAGRAPH_SEPARATOR,
                Character.SURROGATE,
                Character.UNASSIGNED,
            )

        /** [name], or with a number before it when [names] has it: two can become the same one. */
        internal fun freeName(name: String, names: MutableSet<String>): String {
            var free = name
            var number = 2
            while (!names.add(free.lowercase())) {
                free = "$number-$name"
                number += 1
            }
            return free
        }
    }
}
