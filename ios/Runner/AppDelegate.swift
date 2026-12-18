import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "TimerScreenAwake") {
      let channel = FlutterMethodChannel(
        name: "calisync/timer_screen", binaryMessenger: registrar.messenger())
      channel.setMethodCallHandler { call, result in
        guard call.method == "setKeepAwake" else {
          result(FlutterMethodNotImplemented)
          return
        }
        UIApplication.shared.isIdleTimerDisabled = call.arguments as? Bool == true
        result(nil)
      }
    }
  }
}

class SceneDelegate: FlutterSceneDelegate {
  private var secureTextField: UITextField?

  override func scene(
    _ scene: UIScene,
    willConnectTo session: UISceneSession,
    options connectionOptions: UIScene.ConnectionOptions
  ) {
    super.scene(scene, willConnectTo: session, options: connectionOptions)
    enableScreenSecurity()
  }

  override func sceneDidBecomeActive(_ scene: UIScene) {
    super.sceneDidBecomeActive(scene)
    enableScreenSecurity()
  }

  private func enableScreenSecurity() {
    #if DEBUG && targetEnvironment(simulator)
    // Only the screenshot workflow inserts this key in its temporary checkout.
    // Device builds and release builds always retain screen protection.
    if Bundle.main.object(forInfoDictionaryKey: "CalisyncStoreScreenshots") as? Bool == true {
      return
    }
    #endif
    guard secureTextField == nil, let window = window,
          let superlayer = window.layer.superlayer else { return }

    let textField = UITextField(frame: .zero)
    textField.isSecureTextEntry = true
    textField.isUserInteractionEnabled = false
    textField.translatesAutoresizingMaskIntoConstraints = false
    textField.backgroundColor = .clear
    textField.text = " "

    window.addSubview(textField)
    NSLayoutConstraint.activate([
      textField.leadingAnchor.constraint(equalTo: window.leadingAnchor),
      textField.trailingAnchor.constraint(equalTo: window.trailingAnchor),
      textField.topAnchor.constraint(equalTo: window.topAnchor),
      textField.bottomAnchor.constraint(equalTo: window.bottomAnchor)
    ])

    superlayer.addSublayer(textField.layer)
    textField.layer.sublayers?.first?.addSublayer(window.layer)

    secureTextField = textField
  }
}
