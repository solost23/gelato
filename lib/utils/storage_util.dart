import 'package:shared_preferences/shared_preferences.dart'; 
import 'dart:convert'; 

class StorageUtil {
  static late SharedPreferences _prefs; 

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance(); 
  }

  static Future<void> insert(String key, dynamic value) async {
    if (value is String) {
      await _prefs.setString(key, value); 
    } else if (value is int) {
      await _prefs.setInt(key, value); 
    } else if (value is bool) {
      await _prefs.setBool(key, value); 
    } else if (value is double) {
      await _prefs.setDouble(key, value); 
    } else if (value is Map) {
      await _prefs.setString(key, jsonEncode(value)); 
    } else {
      throw Exception('Unsupported type'); 
    }
  }

  static dynamic get(String key) {
    return _prefs.get(key); 
  }

  static bool exist(String key) {
    return _prefs.get(key) != null ? true : false;
  }

  static Map<String, dynamic>? getMap(String key) {
    String? js = _prefs.getString(key);
    return js != null ? jsonDecode(js) : null;  
  }

  static Future<void> delete(String key) async {
    await _prefs.remove(key); 
  }

  static Future<void> clear() async {
    await _prefs.clear(); 
  }
}
