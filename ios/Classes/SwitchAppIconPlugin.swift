import Flutter
import UIKit

public class SwitchAppIconPlugin: NSObject, FlutterPlugin {

    var iconList: List<String> = []

    public static func register(with registrar: FlutterPluginRegistrar) {
        let channel = FlutterMethodChannel(name: "switch_app_icon", binaryMessenger: registrar.messenger())
        let instance = SwitchAppIconPlugin()
        registrar.addMethodCallDelegate(instance, channel: channel)
    }

    public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        switch call.method {
        case "setupAppIcon":
            setupIcon("")
        case "setupIconList":
            iconList = []
        default:
            result(FlutterMethodNotImplemented)
        }
    }

    private func setupIcon(iconName: String) {
        UIApplication.shared.setAlternateIconName(iconName)
    }
}
