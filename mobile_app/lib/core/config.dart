import 'package:flutter/foundation.dart';

class AppConfig {
  static const supabaseUrl = String.fromEnvironment('SUPABASE_URL');
  static const supabaseAnonKey = String.fromEnvironment('SUPABASE_ANON_KEY');

  static void validateClient(String url, String key) {
    origin(url);
    if (key.trim().isEmpty || key.startsWith('sb_secret_')) {
      throw ArgumentError('Supply a publishable Supabase client key.');
    }
  }

  static String origin(String value) {
    final uri = Uri.tryParse(value.trim());
    if (uri == null ||
        !['http', 'https'].contains(uri.scheme) ||
        uri.host.isEmpty ||
        uri.userInfo.isNotEmpty ||
        uri.hasQuery ||
        uri.hasFragment ||
        (uri.path.isNotEmpty && uri.path != '/')) {
      throw ArgumentError('Expected an HTTP(S) origin without a path.');
    }
    return uri.origin;
  }

  static String resolveApi(String override, {required bool androidEmulator}) {
    if (override.trim().isNotEmpty) return origin(override);
    return androidEmulator ? 'http://10.0.2.2:8000' : 'http://localhost:8000';
  }

  static String get apiBaseUrl => resolveApi(
    const String.fromEnvironment('API_BASE_URL'),
    androidEmulator: !kIsWeb && defaultTargetPlatform == TargetPlatform.android,
  );
}
