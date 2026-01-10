import 'package:shared_preferences/shared_preferences.dart';

class WAStorage {
  static const _key = 'wa_number';

  static Future<void> saveNumber(String number) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, number);
  }

  static Future<String?> getNumber() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_key);
  }

  static Future<void> clearNumber() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }
}
