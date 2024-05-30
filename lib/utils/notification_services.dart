import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:services_app/utils/resources.dart';

class NotificationServices {
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;

  Future<String?> getToken() async {
    String? token = await _firebaseMessaging.getToken();
    log(token.toString());
    return token;
  }

  void isRefreshToken() async {
    _firebaseMessaging.onTokenRefresh.listen((event) {
      event.toString();
    });
  }
}
