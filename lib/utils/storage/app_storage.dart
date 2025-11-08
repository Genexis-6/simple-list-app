


import 'package:shared_preferences/shared_preferences.dart';

class AppStorage {
  static SharedPreferences? _storage;

  static Future init() async {
    _storage ??= await SharedPreferences.getInstance();
  }

  static Future<void> add({required String key, required String value}) async {
    await _storage?.setString(key, value);
  }

  static String? get(String key) {
    return _storage?.getString(key);
  }

  static Future<void> remove(String key) async {
    await _storage?.remove(key);
  }
}
