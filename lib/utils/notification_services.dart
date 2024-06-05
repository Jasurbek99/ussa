import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:services_app/utils/resources.dart';

class NotificationServices {
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;

  Future<String?> getToken() async {
    String? token = await _firebaseMessaging.getToken();
    var prefs = await SharedPreferences.getInstance();
    if (token != null) {
      prefs.setString('deviceToken', token);
    }
    if (prefs.getString(AppConstants.accessTokenKey) != null) {
      var accessToken = prefs.getString(AppConstants.accessTokenKey);
      refreshNotificationToken(accessToken, token.toString());
    }
    log(token.toString());
    return token;
  }

  Future<void> isRefreshToken() async {
    _firebaseMessaging.onTokenRefresh.listen((event) {
      event.toString();
      log(event.toString());
    });
  }

  void refreshNotificationToken(String? accessToken, String pushToken) async {
    var headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $accessToken'
    };
    var data = json.encode({"token": pushToken});
    var dio = Dio();
    var response = await dio.request(
      '${AppConstants.hostAPI}/auth/refresh-notification-token',
      options: Options(
        method: 'PUT',
        headers: headers,
      ),
      data: data,
    );

    if (response.statusCode == 200) {
      log('new device token saved');
    } else {
      log(response.statusMessage.toString());
    }
  }
}
