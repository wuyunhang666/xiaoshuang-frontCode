import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

class UuidUtils {
  static Future<dynamic> initUUID() async {
    final prefs = await SharedPreferences.getInstance();
    String? storedUUID = prefs.getString('user_uuid');
    if (storedUUID == null) {
      final uuidV4 = const Uuid().v4();
      storedUUID = _uuidToNumber(uuidV4).toString();
      await prefs.setString('user_uuid', storedUUID);
    }
  
    return storedUUID;
  }

  static int _uuidToNumber(String uuid) {
    int number = 0;
    for (int i = 0; i < uuid.length && i < 6; i++) {
      final hexValue = uuid[i];
      number = number * 16 + (int.tryParse(hexValue, radix: 16) ?? 0);
    }
    return number % 1000000;
  }
}