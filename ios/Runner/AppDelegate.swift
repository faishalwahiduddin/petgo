#if canImport(AppIntents)
import AppIntents
#endif
import Flutter
import UIKit
import Vision
import VisionKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private var pendingOcrResult: FlutterResult?

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)

    let channel = FlutterMethodChannel(
      name: "id.faishal.petgo/ml",
      binaryMessenger: engineBridge.applicationRegistrar.messenger()
    )
    channel.setMethodCallHandler { [weak self] call, result in
      guard let self = self else { return }
      switch call.method {
      case "scanAndRecognizeText":
        self.handleScanAndRecognizeText(result: result)
      default:
        result(FlutterMethodNotImplemented)
      }
    }
  }

  private func handleScanAndRecognizeText(result: @escaping FlutterResult) {
    guard VNDocumentCameraViewController.isSupported else {
      result(FlutterError(code: "UNSUPPORTED", message: "VNDocumentCameraViewController not supported", details: nil))
      return
    }
    DispatchQueue.main.async {
      guard let rootVC = self.activeRootViewController() else {
        result(FlutterError(code: "NO_VIEW_CONTROLLER", message: "Unable to find root view controller", details: nil))
        return
      }
      self.pendingOcrResult = result
      let scanner = VNDocumentCameraViewController()
      scanner.delegate = self
      rootVC.present(scanner, animated: true)
    }
  }

  private func activeRootViewController() -> UIViewController? {
    let scenes = UIApplication.shared.connectedScenes.compactMap { $0 as? UIWindowScene }
    for scene in scenes {
      if let root = scene.windows.first(where: { $0.isKeyWindow })?.rootViewController {
        return root
      }
    }
    return window?.rootViewController
  }

  private func recognizeText(from image: UIImage, completion: @escaping (Result<String, Error>) -> Void) {
    DispatchQueue.global(qos: .userInitiated).async {
      guard let cgImage = image.cgImage else {
        DispatchQueue.main.async {
          completion(.failure(NSError(domain: "PetGoML", code: -1, userInfo: [NSLocalizedDescriptionKey: "Invalid CGImage"])))
        }
        return
      }
      let request = VNRecognizeTextRequest { request, error in
        if let error = error {
          DispatchQueue.main.async { completion(.failure(error)) }
          return
        }
        let observations = request.results as? [VNRecognizedTextObservation] ?? []
        let lines = observations.compactMap { $0.topCandidates(1).first?.string }
        DispatchQueue.main.async {
          completion(.success(lines.joined(separator: "\n")))
        }
      }
      request.recognitionLevel = .accurate
      request.usesLanguageCorrection = true

      do {
        try VNImageRequestHandler(cgImage: cgImage, options: [:]).perform([request])
      } catch {
        DispatchQueue.main.async { completion(.failure(error)) }
      }
    }
  }
}

extension AppDelegate: VNDocumentCameraViewControllerDelegate {
  func documentCameraViewControllerDidCancel(_ controller: VNDocumentCameraViewController) {
    controller.dismiss(animated: true)
    pendingOcrResult?(nil)
    pendingOcrResult = nil
  }

  func documentCameraViewController(_ controller: VNDocumentCameraViewController, didFailWithError error: Error) {
    controller.dismiss(animated: true)
    pendingOcrResult?(FlutterError(code: "SCAN_FAILED", message: error.localizedDescription, details: nil))
    pendingOcrResult = nil
  }

  func documentCameraViewController(
    _ controller: VNDocumentCameraViewController,
    didFinishWith scan: VNDocumentCameraScan
  ) {
    controller.dismiss(animated: true)
    guard scan.pageCount > 0 else {
      pendingOcrResult?(nil)
      pendingOcrResult = nil
      return
    }
    let callback = pendingOcrResult
    pendingOcrResult = nil
    recognizeText(from: scan.imageOfPage(at: 0)) { outcome in
      switch outcome {
      case .success(let text):
        callback?(text)
      case .failure(let error):
        callback?(FlutterError(code: "OCR_FAILED", message: error.localizedDescription, details: nil))
      }
    }
  }
}

#if canImport(AppIntents)
@available(iOS 16.0, *)
struct FleetQuickActionIntent: AppIntent {
  static var title: LocalizedStringResource = "Catat Hewan"
  static var openAppWhenRun: Bool = true

  func perform() async throws -> some IntentResult {
    return .result()
  }
}

@available(iOS 16.0, *)
struct FleetAppShortcuts: AppShortcutsProvider {
  static var appShortcuts: [AppShortcut] {
    AppShortcut(
      intent: FleetQuickActionIntent(),
      phrases: [
        "Catat Hewan di \(.applicationName)",
        "Buka \(.applicationName)",
      ],
      shortTitle: "Catat Hewan",
      systemImageName: "bolt.fill"
    )
  }
}
#endif
