import 'package:get_storage/get_storage.dart';

class localStorage {
  static final GetStorage _storage = GetStorage();

  static Future<void> init() async {
    await GetStorage.init();
  }

  static Future<void> write(String key, dynamic value) async {
    await _storage.write(key, value);
  }

  static dynamic read(String key) {
    return _storage.read(key);
  }

  static Future<void> remove(String key) async {
    await _storage.remove(key);
  }

  static Future<void> clear() async {
    await _storage.erase();
  }
}
