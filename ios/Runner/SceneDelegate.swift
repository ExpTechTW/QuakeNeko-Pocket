import Flutter
import UIKit

class SceneDelegate: FlutterSceneDelegate {
  override func scene(
    _ scene: UIScene,
    willConnectTo session: UISceneSession,
    options connectionOptions: UIScene.ConnectionOptions
  ) {
    super.scene(scene, willConnectTo: session, options: connectionOptions)
    // The tap on a notification that starts the app comes with the scene, and
    // the plugin only listens to the notification centre's delegate. Should the
    // system tell that delegate as well, Dart counts the notification once.
    if let response = connectionOptions.notificationResponse {
      let center = UNUserNotificationCenter.current()
      center.delegate?.userNotificationCenter?(
        center, didReceive: response, withCompletionHandler: {})
    }
  }
}
