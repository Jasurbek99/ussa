import 'package:services_app/models/self_model.dart';
import 'package:services_app/utils/resources.dart';

class AuthProvider extends ChangeNotifier {
  final Dio dio = Dio();
  late UserModel newUser;
  bool? checkBoxValue;

  bool isOnProcess = false;
  bool isLoggingIn = false;
  String? accessToken;
  String? refreshToken;
  String token = '';
  String messageID = '';
  String otpMessageId = '';
  bool? isLoggedIn = false;
  bool? isSubscribed = false;
  SelfModel? selfDetails;

  // List<TextEditingController> otpControllers = [];
  TextEditingController firstTxt = TextEditingController();
  TextEditingController secondTxt = TextEditingController();
  TextEditingController thirdTxt = TextEditingController();
  TextEditingController fourthTxt = TextEditingController();
  TextEditingController fifthTxt = TextEditingController();
  TextEditingController sixthTxt = TextEditingController();

  clearData() {
    selfDetails = null;
    isLoggedIn = null;
    accessToken = null;
    refreshToken == null;
    isSubscribed = null;
  }

  setCheckBoxValue(bool? val) {
    checkBoxValue = val;
  }

  getUserDetails() async {
    var prefs = await SharedPreferences.getInstance();
    isLoggedIn = prefs.getBool('isLoggedIn');
    isSubscribed = prefs.getBool('isSubscribed');
    accessToken = prefs.getString(AppConstants.accessTokenKey);
    refreshToken = prefs.getString(AppConstants.refreshTokenKey);
    if (accessToken != null) {
      getSelfData(accessToken!);
    }
    notifyListeners();
  }

  getSelfData(String token) async {
    try {
      var headers = {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token'
      };
      var response = await dio.request(
        '${AppConstants.hostAPI}/auth/user/me',
        options: Options(
          method: 'GET',
          headers: headers,
        ),
      );

      if (response.statusCode == 200) {
        selfDetails = SelfModel.fromJson(response.data);
        if (selfDetails!.subscription != null) {
          isSubscribed = true;
        }
        log('self data got');
        notifyListeners();
      }
    } on DioException catch (e) {
      if (e.response != null) {
        log('get self data api status code: ${e.response!.statusCode}');
        log('get self data api error: ${e.response}');
        if (e.response!.statusCode == 403) {
          RefreshToken().refreshToken().then((value) {
            getUserDetails();
          });
        }
      }
    }
  }

  Future<Response?> registerUser(UserModel newUser) async {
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
      log('request data: $data');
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

      if (response.statusCode == 201) {
        log('user created');
        otpMessageId = response.data["id"];
        isOnProcess = false;
        notifyListeners();
        return response;
      }
    } on DioException catch (e) {
      log(e.response!.statusCode.toString());
      log(e.response!.data.toString());
      isOnProcess = false;
      notifyListeners();
      return e.response;
    }
    return null;
  }

  Future<void> verifyNumber(String phone, int otp) async {
    try {
      var headers = {'Content-Type': 'application/json'};
      var prefs = await SharedPreferences.getInstance();
      String? deviceToken = prefs.getString('deviceToken');
      var data = json.encode({
        "id": otpMessageId,
        "phone": phone,
        "password": "$otp",
        "token": deviceToken.toString(),
      });
      var response = await dio.request(
        '${AppConstants.hostAPI}/auth/user/verify',
        options: Options(
          method: 'POST',
          headers: headers,
        ),
        data: data,
      );
      log(response.statusCode.toString());
      if (response.statusCode == 200) {
        prefs.setBool('isLoggedIn', true);
        prefs.setString('ACCESS_TOKEN', response.data['access_token']);
        prefs.setString('REFRESH_TOKEN', response.data['refresh_token']);
        isLoggedIn = true;
        getUserDetails();
        // disposeControllers();
        clearControllers();
        log('verify edildi');
        log(json.encode(response.data));
      }
    } on DioException catch (e) {
      log(e.error.toString());
    }
  }

  int allTxtController(bool isAuth) {
    var allTexts = isAuth
        ? "${firstTxt.text}${secondTxt.text}${thirdTxt.text}${fourthTxt.text}${fifthTxt.text}${sixthTxt.text}"
        : "${firstTxt.text}${secondTxt.text}${thirdTxt.text}${fourthTxt.text}${fifthTxt.text}";
    var integers = int.tryParse(allTexts);
    if (integers == null) {
      // clearControllers();
      return 0;
    } else {
      // clearControllers();
      return integers;
    }
  }

  clearControllers() {
    firstTxt.clear();
    secondTxt.clear();
    thirdTxt.clear();
    fourthTxt.clear();
    fifthTxt.clear();
    sixthTxt.clear();
  }

  disposeControllers() {
    firstTxt.dispose();
    secondTxt.dispose();
    thirdTxt.dispose();
    fourthTxt.dispose();
    fifthTxt.dispose();
    sixthTxt.dispose();
  }

  Future<Response?> loginUser(String phoneNumber, String password) async {
    try {
      isLoggingIn = true;
      var prefs = await SharedPreferences.getInstance();
      String? deviceToken = prefs.getString('deviceToken');
      var headers = {'Content-Type': 'application/json'};
      var data = json.encode({
        "phone": phoneNumber,
        "password": password,
        "token": deviceToken.toString(),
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
        getUserDetails();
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
      var data = json.encode({"phone": phone});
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
      var prefs = await SharedPreferences.getInstance();
      String? deviceToken = prefs.getString('deviceToken');
      var data = json.encode({
        "id": messageID,
        "phone": phone,
        "otp": otp,
        "password": newPassword,
        "token": deviceToken.toString(),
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
        // getUserDetails();
        return response;
      }
    } on DioException catch (e) {
      debugPrint('verify new password request error: ${e.error}');
    }
    return null;
  }

  Future<Response?> updateUserData(UserModel user) async {
    try {
      var prefs = await SharedPreferences.getInstance();
      var token = prefs.getString(AppConstants.accessTokenKey);
      log('request body -> ${user.toString()}');
      var headers = {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token'
      };
      var data = json.encode({
        // "id": 0,
        "fullname": user.firstName,
        "phone": user.phoneNumber,
        "address": user.address,
        // "password": user.password,
        // "is_verified": true,
        // "subscription_id": user.subscription?.id,
      });
      log('request data -> $data');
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
        getUserDetails();
        return response;
      }
    } on DioException catch (e) {
      if (e.response != null) {
        log('update user data api status code: ${e.response!.statusCode}');
        log('update user data api error: ${e.response}');
        if (e.response!.statusCode == 403) {
          RefreshToken().refreshToken().then((value) => updateUserData(user));
        }
      }
      return e.response;
    }
    return null;
  }
}
