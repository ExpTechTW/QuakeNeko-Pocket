package tw.exptech.quakeneko.pocket

import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity
import org.maplibre.android.MapLibre

class MainActivity : FlutterActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        // The map plugin sets up its HTTP client while it is registered, inside
        // super.onCreate, and that throws an Error unless MapLibre was started.
        // Registration then stops: the map and every plugin after it by name
        // (the share sheet, links) are missing, and only logcat says so.
        MapLibre.getInstance(applicationContext)
        super.onCreate(savedInstanceState)
    }
}
