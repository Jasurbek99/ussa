import 'package:services_app/utils/resources.dart';

class AuthProvider extends ChangeNotifier {
  final Dio dio = Dio();
  late UserModel newUser;

  bool isOnProcess = false;
  bool isLoggingIn = false;
  String? accessToken;
  String? refreshToken;
  String token = '';
  String messageID = '';
  bool? isLoggedIn = false;
  bool? isSubscribed = false;

  // List<TextEditingController> otpControllers = [];
  TextEditingController firstTxt = TextEditingController();
  TextEditingController secondTxt = TextEditingController();
  TextEditingController thirdTxt = TextEditingController();
  TextEditingController fourthTxt = TextEditingController();
  TextEditingController fifthTxt = TextEditingController();
  TextEditingController sixthTxt = TextEditingController();

  getUserDetails() async {
    var prefs = await SharedPreferences.getInstance();
    isLoggedIn = prefs.getBool('isLoggedIn');
    isSubscribed = prefs.getBool('isSubscribed');
    accessToken = prefs.getString(AppConstants.accessTokenKey);
    refreshToken = prefs.getString(AppConstants.refreshTokenKey);
    notifyListeners();
  }

  Future<void> registerUser(UserModel newUser) async {
    try {
      isOnProcess = true;
      this.newUser = newUser;
      notifyListeners();
      var headers = {'Content-Type': 'application/json'};
      var data = json.encode(
        {
          "phone": newUser.phoneNumber,
          "fullname": newUser.firstName,
          "address": newUser.address,
          "password": newUser.password,
        },
      );
      var response = await dio.request(
        '${AppConstants.hostAPI}/auth/user/register',
        options: Options(
          method: 'POST',
          headers: headers,
        ),
        data: data,
      );
      // log(response.statusCode.toString());
      // debugPrint(response.data);

      if (response.statusCode == 200) {
        debugPrint('user created');
        isOnProcess = false;
        notifyListeners();
      }
    } on DioException catch (e) {
      debugPrint(e.error.toString());
      isOnProcess = false;
      notifyListeners();
    }
  }

  Future<void> verifyNumber(int otp) async {
    try {
      var headers = {'Content-Type': 'application/json'};
      var prefs = await SharedPreferences.getInstance();
      var data = json.encode({"password": "$otp"});
      var response = await dio.request(
        '${AppConstants.hostAPI}/auth/user/verify',
        options: Options(
          method: 'POST',
          headers: headers,
        ),
        data: data,
      );
      debugPrint(response.statusCode.toString());
      if (response.statusCode == 200) {
        prefs.setBool('isLoggedIn', true);
        prefs.setString('ACCESS_TOKEN', response.data['access_token']);
        prefs.setString('REFRESH_TOKEN', response.data['refresh_token']);
        isLoggedIn = true;
        debugPrint('verify edildi');
        debugPrint(json.encode(response.data));
      }
    } on DioException catch (e) {
      debugPrint(e.error.toString());
    }
  }

  int allTxtController(bool isAuth) {
    var allTexts = isAuth
        ? "${firstTxt.text}${secondTxt.text}${thirdTxt.text}${fourthTxt.text}${fifthTxt.text}${sixthTxt.text}"
        : "${firstTxt.text}${secondTxt.text}${thirdTxt.text}${fourthTxt.text}${fifthTxt.text}";
    var integers = int.tryParse(allTexts);
    if (integers == null) {
      return 0;
    } else {
      return integers;
    }
  }

  Future<Response?> loginUser(String phoneNumber, String password) async {
    try {
      isLoggingIn = true;
      var prefs = await SharedPreferences.getInstance();
      var headers = {'Content-Type': 'application/json'};
      var data = json.encode({
        "phone": phoneNumber,
        "password": password,
      });
      var response = await dio.request(
        '${AppConstants.hostAPI}/auth/user/login',
        options: Options(
          method: 'POST',
          headers: headers,
        ),
        data: data,
      );

      if (response.statusCode == 200) {
        prefs.setBool('isLoggedIn', true);
        prefs.setString('ACCESS_TOKEN', response.data['access_token']);
        prefs.setString('REFRESH_TOKEN', response.data['refresh_token']);
        isLoggedIn = true;
        isLoggingIn = false;
        notifyListeners();
        debugPrint(' user logged in successfully');
        return response;
      }
    } on DioException catch (e) {
      debugPrint(e.response.toString());
      isLoggingIn = false;
      notifyListeners();
      return e.response!;
    }
    return null;
  }

  Future<void> forgotPassword(String phone) async {
    try {
      var headers = {'Content-Type': 'application/json'};
      var data = json.encode({"phone": "61926546"});
      var response = await dio.request(
        '${AppConstants.hostAPI}/auth/user/forget-password',
        options: Options(
          method: 'POST',
          headers: headers,
        ),
        data: data,
      );

      if (response.statusCode == 200) {
        messageID = response.data['id'];
      }
    } on DioException catch (e) {
      debugPrint('forgot password request error: ${e.error}');
    }
  }

  Future<Response?> verifyNewPassword(
      String phone, String newPassword, String otp) async {
    try {
      var headers = {'Content-Type': 'application/json'};
      var data = json.encode({
        "id": messageID,
        "phone": phone,
        "otp": otp,
        "password": newPassword,
      });
      var dio = Dio();
      var response = await dio.request(
        '${AppConstants.hostAPI}/auth/user/new-password',
        options: Options(
          method: 'POST',
          headers: headers,
        ),
        data: data,
      );

      if (response.statusCode == 200) {
        debugPrint(json.encode(response.data));
        return response;
      }
    } on DioException catch (e) {
      debugPrint('verify new password request error: ${e.error}');
    }
    return null;
  }
}
