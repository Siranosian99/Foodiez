import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  static late SharedPreferences prefs;

  static Future<void> init() async {
    prefs = await SharedPreferences.getInstance();
  }

  static Future<void> savePrice(int price) async {
    await prefs.setInt('addedPrice', price);
  }

  static Future<int> getPrice() async {
    return prefs.getInt('addedPrice') ?? 0;
  }
  static Future<void> saveList(List<String> data) async {
     prefs.setStringList('foodList', data);
  }
  static Future<List<String>>getList() async{
    List<String> serializedList = prefs.getStringList('foodList') ?? [];
    return serializedList;
  }
}
