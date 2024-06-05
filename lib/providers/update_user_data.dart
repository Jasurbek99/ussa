import 'package:services_app/utils/resources.dart';

class UpdateUserDataProvider extends ChangeNotifier {
  final Dio dio = Dio();
  updateUserData(UserModel user) async {
    try {
      var prefs = await SharedPreferences.getInstance();
      var token = prefs.getString(AppConstants.accessTokenKey);
      var headers = {
        'Content-Type': 'text/plain',
        'Authorization': 'Bearer $token'
      };
      var data = json.encode({
        "id": 1,
        "fullname": user.firstName,
        "phone": user.phoneNumber,
        "address": user.address,
        "password": "",
        "is_verified": true,
        "subscription_id": user.subscription!.id,
      });
      var response = await dio.request(
        '${AppConstants.hostAPI}/users',
        options: Options(
          method: 'PUT',
          headers: headers,
        ),
        data: data,
      );

      if (response.statusCode == 200) {
        log('user data updated successfully');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        log('update user data api status code: ${e.response!.statusCode}');
        log('update user data api error: ${e.response}');
        if (e.response!.statusCode == 403) {
          RefreshToken().refreshToken().then((value) => updateUserData(user));
        }
      }
    }
  }
}
