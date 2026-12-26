import 'package:flutter_test/flutter_test.dart';
import 'package:mediqueue_mobile/core/config.dart';

void main() {
  test('Use the emulator gateway only on Android', () {
    expect(AppConfig.resolveApi('', androidEmulator: true), 'http://10.0.2.2:8000');
    expect(AppConfig.resolveApi('', androidEmulator: false), 'http://localhost:8000');
  });

  test('Normalize a configured server before appending route paths', () {
    final url = AppConfig.resolveApi('https://api.example.org/', androidEmulator: true);
    expect('$url/api/v1/appointments', 'https://api.example.org/api/v1/appointments');
  });

  test('Reject missing settings, embedded credentials and duplicate route prefixes', () {
    for (final value in ['', 'host', 'ftp://example.org', 'https://user@example.org',
      'https://example.org/api/v1', 'https://example.org/?query', 'https://example.org/#x']) {
      expect(() => AppConfig.origin(value), throwsArgumentError);
    }
    for (final value in [' ', 'sb_secret_example']) {
      expect(() => AppConfig.validateClient('https://example.org', value), throwsArgumentError);
    }
    AppConfig.validateClient('https://example.org', 'public-example');
  });
}
