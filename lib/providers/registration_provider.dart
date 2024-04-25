import 'dart:async';
import 'dart:convert';
import 'package:services_app/providers/user_details_provider.dart';
import 'package:services_app/utils/resources.dart';

class RegistrationProvider extends ChangeNotifier {
  final Dio dio = Dio();
  late UserModel newUser;
  bool isLoggedIn = false;
  bool isOnProcess = false;
  String token = '';

  // List<TextEditingController> otpControllers = [];
  TextEditingController firstTxt = TextEditingController();
  TextEditingController secondTxt = TextEditingController();
  TextEditingController thirdTxt = TextEditingController();
  TextEditingController fourthTxt = TextEditingController();
  TextEditingController fifthTxt = TextEditingController();
  TextEditingController sixthTxt = TextEditingController();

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
      print(response.statusCode);
      print(response.data);

      if (response.statusCode == 200) {
        print('user created');
        isOnProcess = false;
        notifyListeners();
      }
    } on DioException catch (e) {
      print(e.error);
      isOnProcess = false;
      notifyListeners();
    }
  }

  Future<void> loginUser(String phoneNumber, String password) async {
    try {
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
        UserDetailsProvider().getUserDetails();
        print(' user logged in successfully');
      }
    } on DioException catch (e) {
      print(e.error);
    }
  }

  int allTxtController() {
    var allTexts =
        "${firstTxt.text}${secondTxt.text}${thirdTxt.text}${fourthTxt.text}${fifthTxt.text}${sixthTxt.text}";
    var integers = int.tryParse(allTexts);
    if (integers == null) {
      return 0;
    } else {
      return integers;
    }
  }

  Future<void> verifyNumber(int otp) async {
    try {
      var headers = {'Content-Type': 'application/json'};
      var data = json.encode({
        "access_token":
            'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJleHAiOjE3MTM5NzY2NTIsInBob25lIjoiNjE5MjY1NDYifQ.KVNSh5gkoescav-xxJv33481WGTtS9W0LNc-EIytdw4',
        "password": "$otp"
      });
      var response = await dio.request(
        '${AppConstants.hostAPI}/auth/user/verify',
        options: Options(
          method: 'POST',
          headers: headers,
        ),
        data: data,
      );
      print(response.statusCode);
      if (response.statusCode == 200) {
        print('verify edildi');
        print(json.encode(response.data));
      }
    } on DioException catch (e) {
      print(e.error);
    }
  }
}
