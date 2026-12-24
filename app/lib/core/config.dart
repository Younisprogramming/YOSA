import 'package:flutter/foundation.dart';

/// Override with `--dart-define=API_BASE_URL=https://...` for real devices.
abstract final class AppConfig {
  static const _override = String.fromEnvironment('API_BASE_URL');

  static String get apiBaseUrl {
    if (_override.isNotEmpty) return _override;
    // An Android emulator reaches the host machine through 10.0.2.2.
    final emulator = !kIsWeb && defaultTargetPlatform == TargetPlatform.android;
    return emulator ? 'http://10.0.2.2:5000' : 'http://127.0.0.1:5000';
  }
}
