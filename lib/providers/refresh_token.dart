import 'package:services_app/utils/resources.dart';

class RefreshToken {
  Future<void> refreshToken() async {
    var prefs = await SharedPreferences.getInstance();
    var token = prefs.getString('REFRESH_TOKEN');
    var headers = {'Content-Type': 'application/json'};
    var data = json.encode({"refresh_token": token});
    var dio = Dio();
    var response = await dio.request(
      '${AppConstants.hostAPI}/auth/refresh-token',
      options: Options(
        method: 'POST',
        headers: headers,
      ),
      data: data,
    );

    if (response.statusCode == 200) {
      log(json.encode(response.data).toString());
      var accessToken = response.data['access_token'];
      prefs.setString(AppConstants.accessTokenKey, accessToken);
    } else {
      log(response.statusMessage.toString());
    }
  }
}
