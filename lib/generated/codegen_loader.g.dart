import 'dart:ui';
import 'package:easy_localization/easy_localization.dart' show AssetLoader;

class CodegenLoader extends AssetLoader {
  const CodegenLoader();

  @override
  Future<Map<String, dynamic>> load(String path, Locale locale) {
    return Future.value(mapLocales[locale.toString()]);
  }

  static const Map<String, dynamic> enUS = {
    "title": "Hello",
    "chooseLang": "Choose Language",
    "reset_locale": "Reset Language",
    "homePage": "Home Page",
    "orders": "Orders",
    "profile": "Profile",
    "notifications": "Notifications",
    "myCards": "My Cards",
    "personalInfo": "Personal Information",
    "subscriptions": "Subscriptions",
    "language": "Language",
    "aboutUs": "About Us",
    "termsAndConditions": "Terms and Conditions",
    "logOut": "Log Out",
  };
  static const Map<String, dynamic> en = {
    "title": "Hello",
    "chooseLang": "Choose Language",
    "reset_locale": "Reset Language",
    "homePage": "Home Page",
    "orders": "Orders",
    "profile": "Profile",
    "notifications": "Notifications",
    "myCards": "My Cards",
    "personalInfo": "Personal Information",
    "subscriptions": "Subscriptions",
    "language": "Language",
    "aboutUs": "About Us",
    "termsAndConditions": "Terms and Conditions",
    "logOut": "Log Out",
  };

  static const Map<String, dynamic> ruRU = {
    "title": "Привет!",
    "chooseLang": "Выберите язык",
    "reset_locale": "Сбросить язык",
  };
  static const Map<String, dynamic> ru = {
    "title": "Привет!",
    "chooseLang": "Выберите язык",
    "reset_locale": "Сбросить язык",
  };

  static const Map<String, dynamic> trTM = {
    "title": "Salam!",
    "chooseLang": "Dil saýlaň",
    "reset_locale": "Dil sazlamalaryny aýyr",
    "home_page": "Baş sahypa",
    "orders": "Sargytlarym",
    "profile": "Hasabym",
    "notifications": "Bildirişler",
    "myCards": "Kartlarym",
    "personalInfo": "Şahsy maglumatlarym",
    "subscriptions": "Abuna görnüşleri",
    "language": "Dil",
    "aboutUs": "Biz hakynda",
    "termsAndConditions": "Howpsuzlyk düzgünleri",
    "toLogOut": "Akkauntdan çykmak",
    "chooseService": "Hyzmaty saýlaň",
    "typesOfServices": "Hyzmat görnüşleri",
    "nextPage": "Indiki sahypa",
    "yes": "Hawa",
    "no": "Ýok",
    "signUp": "Agza bol",
    "toSignUp": "Agza bolmak",
    "phoneNumber": "Telefon belgisi",
    "password": "Açar söz",
    "toLogIn": "Içeri girmek",
    "logIn": "Içeri gir",
    "fullName": "Doly adyňyz",
    "address": "Salgy",
    "chooseDate": "Sene saýlaň",
    "uploadFile": "Faýl ýükläň",
    "capturePhoto": "Surata düşür",
    "send": "Ugrat",
    "upcoming": "Ýetip gelýän",
    "completed": "Tamamlanan",
    "declined": "Ýatyrlan",
    "toDecline": "Ýatyr",
    "service": "Hyzmat",
    "category": "Kategoriýa",
    "dateAndTime": "Sene we Wagt",
    "location": "Lokasiýa",
    "noCard": "Kart ýok",
    "addCard": "Kart goş",
    "toAddCard": "Kart goşmak",
    "cardNumber": "Kartyň belgisi",
    "cardPeriod": "Kartyň möhleti",
    "noSubscription": "Abuna ýok",
    "remainingTime": "Galan wagt",
    "myAccount": "Hasabym",
    "turkmen": "Türkmen",
    "russian": "Rusça",
    "duration": "Dowamlylygy",
    // "toContinue": "Dowam et",
    "message": {
      "confirmedOrder":
          "Sargydyňyz üstünlikli kabul edildi. Birikdirilen ussa barada gysga wagtda habar ederis",
      "authMessage": "Telefon belgi ýa-da açar söz nädogry!",
    }
  };

  static const Map<String, dynamic> tr = {
    "title": "Salam!",
    "chooseLang": "Dil saýlaň",
    "reset_locale": "Dil sazlamalaryny aýyr",
    "home_page": "Baş sahypa",
    "orders": "Sargytlarym",
    "profile": "Hasabym",
    "notifications": "Bildirişler",
    "myCards": "Kartlarym",
    "personalInfo": "Şahsy maglumatlarym",
    "subscriptions": "Abuna görnüşleri",
    "language": "Dil",
    "aboutUs": "Biz hakynda",
    "termsAndConditions": "Howpsuzlyk düzgünleri",
    "toLogOut": "Akkauntdan çykmak",
    "chooseService": "Hyzmaty saýlaň",
    "typesOfServices": "Hyzmat görnüşleri",
    "nextPage": "Indiki sahypa",
    "yes": "Hawa",
    "no": "Ýok",
    "signUp": "Agza bol",
    "toSignUp": "Agza bolmak",
    "phoneNumber": "Telefon belgisi",
    "password": "Açar söz",
    "toLogIn": "Içeri girmek",
    "logIn": "Içeri gir",
    "fullName": "Doly adyňyz",
    "address": "Salgy",
    "chooseDate": "Sene saýlaň",
    "uploadFile": "Faýl ýükläň",
    "capturePhoto": "Surata düşür",
    "send": "Ugrat",
    "upcoming": "Ýetip gelýän",
    "completed": "Tamamlanan",
    "declined": "Ýatyrlan",
    "toDecline": "Ýatyr",
    "service": "Hyzmat",
    "category": "Kategoriýa",
    "dateAndTime": "Sene we Wagt",
    "location": "Lokasiýa",
    "noCard": "Kart ýok",
    "addCard": "Kart goş",
    "toAddCard": "Kart goşmak",
    "cardNumber": "Kartyň belgisi",
    "cardPeriod": "Kartyň möhleti",
    "noSubscription": "Abuna ýok",
    "remainingTime": "Galan wagt",
    "myAccount": "Hasabym",
    "turkmen": "Türkmen",
    "russian": "Rusça",
    "duration": "Dowamlylygy",
    "toContinue": "Dowam et",
    "message": {
      "confirmedOrder":
          "Sargydyňyz üstünlikli kabul edildi. Birikdirilen ussa barada gysga wagtda habar ederis",
      "authMessage": "Telefon belgi ýa-da açar söz nädogry!",
    }
  };

  static const Map<String, Map<String, dynamic>> mapLocales = {
    "en_US": enUS,
    "en": en,
    "ru_RU": ruRU,
    "ru": ru,
    "tk_TM": trTM,
    "tk": tr,
  };
}
