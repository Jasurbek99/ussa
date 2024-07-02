import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';

class SettingsProvider with ChangeNotifier {
  String localeCode = 'tr';

  Box? loginBox;
  Box? dataBox;

  changeLanguage(String code) async {
    localeCode = code;
    notifyListeners();
    var dilBox = await Hive.openBox("dil");
    dilBox.put('language', localeCode);
  }

  getLocale() async {
    if (Hive.isBoxOpen("dil") == false) {
      await Hive.openBox("dil");
      dataBox = Hive.box('dil');
    } else {
      dataBox = Hive.box('dil');
    }

    localeCode = dataBox!.get('language') ?? 'tr';
    notifyListeners();
  }
}
