import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  static late SharedPreferences prefs;

  static Future init() async {
    prefs = await SharedPreferences.getInstance();
  }

  static Future setOnboardingSeen() async =>
      await prefs.setBool("onboardingSeen", true);

  static bool get onboardingSeen =>
      prefs.getBool("onboardingSeen") ?? false;

  static Future setLoggedIn(bool value) async =>
      await prefs.setBool("isLoggedIn", value);

  static bool get isLoggedIn =>
      prefs.getBool("isLoggedIn") ?? false;

  // FIXED USERS STORAGE
  static Future saveUser(String email, String password) async {
    List<String> users = prefs.getStringList("users") ?? [];
    users.add(jsonEncode({"email": email, "password": password}));
    await prefs.setStringList("users", users);
  }

  static bool validateUser(String email, String password) {
    List<String> users = prefs.getStringList("users") ?? [];
    for (var user in users) {
      var data = jsonDecode(user);
      if (data["email"] == email && data["password"] == password) {
        return true;
      }
    }
    return false;
  }

  // FIXED ADDRESS STORAGE
  static Future saveAddress(String address) async {
    List<String> list = prefs.getStringList("addresses") ?? [];
    list.add(address);
    await prefs.setStringList("addresses", list);
  }

  static List<String> get addresses =>
      prefs.getStringList("addresses") ?? [];

  static Future logout() async =>
      await prefs.setBool("isLoggedIn", false);
}
