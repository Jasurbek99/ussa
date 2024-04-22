import 'dart:convert';

import 'package:services_app/utils/resources.dart';

class RegistrationProvider extends ChangeNotifier {
  final Dio dio = Dio();
  late final UserModel newUser;
  bool isLoggedIn = false;

  getUserData(UserModel newUser) async {
    isLoggedIn = true;
    notifyListeners();
    try {
      this.newUser = newUser;
      notifyListeners();
      var headers = {'Content-Type': 'application/json'};
      var data = json.encode(
        {
          "user": {
            "phone_number": newUser.phoneNumber,
            "first_name": newUser.firstName,
            "last_name": newUser.lastName,
            "address": newUser.address,
            "password": newUser.password,
          },
        },
      );
      var response = await dio.request(
        '${AppConstants.hostAPI}/api/auth/messages',
        options: Options(
          method: 'POST',
          headers: headers,
        ),
        data: data,
      );

      if (response.statusCode == 200) {
        print('user created');
      }
    } on DioException catch (e) {
      print(e.error);
    }
  }
}
