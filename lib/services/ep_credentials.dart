import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// EasyPost keys and active mode for the tablet console.
///
/// Desktop equivalent: `app/core/credential_store.py`. Keys live in Android
/// Keystore via flutter_secure_storage — never in shared preferences, never
/// sent to the mobile proxy.
class EpCredentials {
  static const modeTest = 'test';
  static const modeProduction = 'production';

  final String? testKey;
  final String? productionKey;
  final String activeMode;

  const EpCredentials({
    this.testKey,
    this.productionKey,
    this.activeMode = modeTest,
  });

  bool get hasAnyKey =>
      (testKey != null && testKey!.isNotEmpty) ||
      (productionKey != null && productionKey!.isNotEmpty);

  String? get activeKey =>
      activeMode == modeProduction ? productionKey : testKey;

  bool get isProduction => activeMode == modeProduction;

  EpCredentials copyWith({
    String? testKey,
    String? productionKey,
    String? activeMode,
    bool clearTest = false,
    bool clearProduction = false,
  }) {
    return EpCredentials(
      testKey: clearTest ? null : (testKey ?? this.testKey),
      productionKey: clearProduction ? null : (productionKey ?? this.productionKey),
      activeMode: activeMode ?? this.activeMode,
    );
  }
}

class EpCredentialStore {
  EpCredentialStore({FlutterSecureStorage? storage})
      : _storage = storage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _storage;

  static const _kTest = 'ep_test_key';
  static const _kProd = 'ep_production_key';
  static const _kMode = 'ep_active_mode';

  Future<EpCredentials> load() async {
    final test = await _storage.read(key: _kTest);
    final prod = await _storage.read(key: _kProd);
    final mode = await _storage.read(key: _kMode) ?? EpCredentials.modeTest;
    return EpCredentials(
      testKey: test,
      productionKey: prod,
      activeMode: mode == EpCredentials.modeProduction
          ? EpCredentials.modeProduction
          : EpCredentials.modeTest,
    );
  }

  Future<void> save(EpCredentials c) async {
    if (c.testKey == null || c.testKey!.isEmpty) {
      await _storage.delete(key: _kTest);
    } else {
      await _storage.write(key: _kTest, value: c.testKey);
    }
    if (c.productionKey == null || c.productionKey!.isEmpty) {
      await _storage.delete(key: _kProd);
    } else {
      await _storage.write(key: _kProd, value: c.productionKey);
    }
    await _storage.write(key: _kMode, value: c.activeMode);
  }

  Future<void> clear() async {
    await _storage.delete(key: _kTest);
    await _storage.delete(key: _kProd);
    await _storage.delete(key: _kMode);
  }
}
