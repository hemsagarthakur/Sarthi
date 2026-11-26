import 'package:flutter_secure_storage/flutter_secure_storage.dart';

abstract interface class SecureStorageBackend {
  Future<String?> read(String key);
  Future<void> write(String key, String value);
  Future<void> delete(String key);
}

class FlutterSecureStorageBackend implements SecureStorageBackend {
  FlutterSecureStorageBackend({FlutterSecureStorage? storage})
    : _storage = storage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _storage;

  @override
  Future<String?> read(String key) => _storage.read(key: key);

  @override
  Future<void> write(String key, String value) =>
      _storage.write(key: key, value: value);

  @override
  Future<void> delete(String key) => _storage.delete(key: key);
}

/// The token key is reserved for future authentication; no token is created here.
class SecureTokenStore {
  SecureTokenStore({SecureStorageBackend? backend})
    : _backend = backend ?? FlutterSecureStorageBackend();

  static const accessTokenKey = 'auth_access_token';
  final SecureStorageBackend _backend;

  Future<String?> readAccessToken() => _backend.read(accessTokenKey);

  Future<void> saveAccessToken(String token) {
    if (token.isEmpty) throw ArgumentError.value(token, 'token', 'Empty token');
    return _backend.write(accessTokenKey, token);
  }

  Future<void> deleteAccessToken() => _backend.delete(accessTokenKey);
}
