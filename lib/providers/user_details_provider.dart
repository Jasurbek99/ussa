import 'package:services_app/utils/resources.dart';

class UserDetailsProvider extends ChangeNotifier {
  bool? isLoggedIn;
  String? accessToken, refreshToken;
  // getUserDetails() async {
  //   var prefs = await SharedPreferences.getInstance();
  //   isLoggedIn = prefs.getBool('isLoggedIn');
  //   accessToken = prefs.getString('ACCES_TOKEN');
  //   refreshToken = prefs.getString('REFRESH_TOKEN');
  //   notifyListeners();
  // }
}
