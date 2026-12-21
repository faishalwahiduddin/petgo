/// Web/unsupported stub — Web is intentionally not handled for native ML features.
class PlatformMlBridge {
  PlatformMlBridge._();
  static final PlatformMlBridge instance = PlatformMlBridge._();

  bool get isSupported => false;

  Future<String?> scanAndRecognizeText() async => null;
}
