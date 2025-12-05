// lib/helpers/storage.dart
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class Storage {
  // user: {username, password}
  static Future<void> saveUser(Map<String, String> user) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('user', jsonEncode(user));
  }

  static Future<Map<String, String>?> readUser() async {
    final prefs = await SharedPreferences.getInstance();
    final s = prefs.getString('user');
    if (s == null) return null;
    final map = jsonDecode(s) as Map<String, dynamic>;
    return map.map((k, v) => MapEntry(k, v.toString()));
  }

  static Future<void> setLoggedIn(bool v) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool('loggedIn', v);
  }

  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('loggedIn') ?? false;
  }

  // schedules: list of maps with fields: id, subject, day, time, room, status ('active','postponed','done')
  static Future<void> saveSchedules(List<Map<String, String>> list) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('schedules', jsonEncode(list));
  }

  static Future<List<Map<String, String>>> readSchedules() async {
    final prefs = await SharedPreferences.getInstance();
    final s = prefs.getString('schedules');
    if (s == null) return [];
    final data = jsonDecode(s) as List<dynamic>;
    return data.map((e) => Map<String, String>.from(e as Map)).toList();
  }

  static Future<void> setDarkMode(bool v) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool('darkMode', v);
  }

  static Future<bool> getDarkMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('darkMode') ?? false;
  }
}
