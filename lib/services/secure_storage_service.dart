import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageService {
  final _storage = const FlutterSecureStorage();

  Future<void> writeSecureData(String key, String value) async {
    await _storage.write(key: key, value: value);
  }

  Future<String?> readSecureData(String key) async {
    return await _storage.read(key: key);
  }

  Future<void> deleteSecureData(String key) async {
    await _storage.delete(key: key);
  }

  // Write an enum as a string
  Future<void> writeSecureEnum<T>(String key, T value) async {
    await _storage.write(key: key, value: value.toString().split('.').last);
  }

  // Read an enum from a string
  Future<T?> readSecureEnum<T>(String key, List<T> values) async {
    // TODO: FIX NULL ISSUE HERE IN READ SECURE ENUM
    String? value = await _storage.read(key: key);
    if (value == null) return null;
    try {
      return values.firstWhere(
        (e) => e.toString().split('.').last == value,
      );
    } catch (e) {
      return null; // Return null if the value doesn't match any enum value
    }
  }
}
