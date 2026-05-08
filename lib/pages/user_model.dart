import 'package:shared_preferences/shared_preferences.dart';

class UserModel {
  static String name = "";
  static String nim = "";
  static String kelas = "";
  static String address = "";
  static String gender = "";
  static String dateOfBirth = "";

  // 🔥 SIMPAN DATA KE LOCAL STORAGE
  static Future<void> save() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString("name", name);
    await prefs.setString("nim", nim);
    await prefs.setString("kelas", kelas);
    await prefs.setString("address", address);
    await prefs.setString("gender", gender);
    await prefs.setString("dob", dateOfBirth);

    print("DATA SAVED ✔️");
  }

  // 🔥 LOAD DATA DARI LOCAL STORAGE
  static Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();

    name = prefs.getString("name") ?? "";
    nim = prefs.getString("nim") ?? "";
    kelas = prefs.getString("kelas") ?? "";
    address = prefs.getString("address") ?? "";
    gender = prefs.getString("gender") ?? "";
    dateOfBirth = prefs.getString("dob") ?? "";

    print("DATA LOADED ✔️");
    print("NAME: $name");
  }

  // 🔥 RESET DATA (kalau mau testing)
  static Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.clear();

    name = "";
    nim = "";
    kelas = "";
    address = "";
    gender = "";
    dateOfBirth = "";

    print("DATA CLEARED ✔️");
  }
}