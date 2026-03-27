import UIKit
import Flutter
import GoogleMaps

@UIApplicationMain
@objc class GeneratedPluginRegistrant: NSObject {
 public static func register(with registry: FlutterEngine) throws {
    try GMAMapsPlugin.register(with: registry)
  }
}

@main
class AppDelegate: FlutterAppDelegate {
    override func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        // Initialize Google Maps
        GMSServices.provideAPIKey("YOUR_IOS_GOOGLE_MAPS_API_KEY")
        
        let controller = window?.rootViewController as! FlutterViewController
        let channel = FlutterMethodChannel(name: "com.campuspool.app/maps",
                                         binaryMessenger: controller.binaryMessenger)
        
        GeneratedPluginRegistrant.register(with: self)
        return super.application(application, didFinishLaunchingWithOptions: launchOptions)
    }
}
