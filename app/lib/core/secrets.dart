import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Keys that must never reach the database, a backup or a log.
abstract interface class SecretStore {
  Future<String?> read(String name);
  Future<void> write(String name, String value);
  Future<void> delete(String name);
}

const databaseKeyName = 'diary_key';
String apiKeyName(String providerId) => 'api_key_$providerId';

class DeviceSecretStore implements SecretStore {
  const DeviceSecretStore();

  static const _storage = FlutterSecureStorage(
    // The default wipes every secret when the Keystore reports an error. That
    // would make the encrypted diary unreadable for good.
    aOptions: AndroidOptions(resetOnError: false),
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.first_unlock_this_device,
    ),
  );

  @override
  Future<String?> read(String name) => _storage.read(key: name);

  @override
  Future<void> write(String name, String value) =>
      _storage.write(key: name, value: value);

  @override
  Future<void> delete(String name) => _storage.delete(key: name);
}
