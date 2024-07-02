import 'package:services_app/utils/resources.dart';

class SubscriptionProvider extends ChangeNotifier {
  final Dio dio = Dio();
  List<SubscriptionModel> subscriptions = [];
  bool isDataGetting = false;
  bool? isSubscribed = false;
  bool isBuyingSubscription = false;
  Map<String, dynamic> privacy = {}, aboutUs = {};
  getUserData() async {
    var prefs = await SharedPreferences.getInstance();
    isSubscribed = prefs.getBool(AppConstants.isSubscribedKey);
  }

  String getPrivacyText(String loc) {
    log(loc);
    if (loc == "tr") loc = "tk";

    String t = privacy[loc] ?? "";
    return t;
  }

  String getAboutUsText(String loc) {
    log(loc);
    if (loc == "tr") loc = "tk";
    String t = aboutUs[loc] ?? "";
    return t;
  }

  getSubscriptions() async {
    if (subscriptions.isEmpty) {
      try {
        isDataGetting = true;
        var headers = {'Authorization': AppConstants.bearerToken};
        var response = await dio.request(
          '${AppConstants.hostAPI}/subscriptions',
          options: Options(
            method: 'GET',
            headers: headers,
          ),
        );
        if (response.statusCode == 200) {
          subscriptions =
              List<SubscriptionModel>.from(response.data.map((subscription) {
            return SubscriptionModel.fromJson(subscription);
          }));
          isDataGetting = false;
          notifyListeners();
        }
      } on DioException catch (e) {
        isDataGetting = false;
        log('getSubscription() error: ${e.error}');
        notifyListeners();
      }
    }
  }

  getAboutUs() async {
    try {
      isDataGetting = true;
      var headers = {'Authorization': AppConstants.bearerToken};
      var response = await dio.request(
        '${AppConstants.hostAPI}/about/by-user',
        options: Options(
          method: 'GET',
          headers: headers,
        ),
      );
      if (response.statusCode == 200) {
        notifyListeners();
        aboutUs = response.data["content"];
      }
    } on DioException catch (e) {
      log('get about us() error: ${e.error}');
      notifyListeners();
    }
    return {};
  }

  getPrivacy() async {
    try {
      isDataGetting = true;
      var headers = {'Authorization': AppConstants.bearerToken};
      var response = await dio.request(
        '${AppConstants.hostAPI}/privacy/by-user',
        options: Options(
          method: 'GET',
          headers: headers,
        ),
      );
      if (response.statusCode == 200) {
        notifyListeners();
        privacy = response.data["content"];
      }
    } on DioException catch (e) {
      log('get privacy()  error: ${e.error}');
      notifyListeners();
    }
    return {};
  }

  Future<Response?> buySubscription(
      int subscriptionId, PaymentMethodModel method) async {
    try {
      var prefs = await SharedPreferences.getInstance();
      var token = prefs.getString(AppConstants.accessTokenKey);
      var headers = {'Authorization': 'Bearer $token'};
      var formattedDate = convertToYYYYMMFormat(method.expiryDate);
      var bankType = '';
      if (method.bankType.contains('Beyle')) {
        bankType = 'halkbank';
      } else if (method.bankType.contains('Senagat')) {
        bankType = 'senagat';
      } else if (method.bankType.contains('Beyle')) {
        bankType = 'rysgal';
      }
      var data = json.encode({
        "subscription_id": subscriptionId,
        "card_type": bankType,
        "expiry": formattedDate,
        "pan": method.cardNumber.replaceAll(' ', ''),
        "cvc": method.cvcNumber,
        "language": "ru"
      });
      var response = await dio.request(
        '${AppConstants.hostAPI}/users/buy-sub',
        options: Options(
          method: 'POST',
          headers: headers,
        ),
        data: data,
      );

      if (response.statusCode == 200) {
        return response;
      }
    } on DioException catch (e) {
      if (e.response != null) {
        log('buy subscription api status code: ${e.response!.statusCode}');
        log('buy subscription api error: ${e.response}');
        if (e.response!.statusCode == 403) {
          RefreshToken().refreshToken();
          buySubscription(subscriptionId, method);
        }
      }
      return e.response;
    }
    return null;
  }

  Future<Response?> verifySubscription(
      int subscriptionId, String mdId, int otp) async {
    try {
      var prefs = await SharedPreferences.getInstance();
      var token = prefs.getString(AppConstants.accessTokenKey);
      var headers = {'Authorization': 'Bearer $token'};
      var data = json.encode({
        "subscription_id": subscriptionId,
        "md_order": mdId,
        "otp": "$otp",
      });
      var dio = Dio();
      var response = await dio.request(
        '${AppConstants.hostAPI}/users/confirm-buy-sub',
        options: Options(
          method: 'POST',
          headers: headers,
        ),
        data: data,
      );

      if (response.statusCode == 200) {
        log('subscription verified');
        isSubscribed = true;
        prefs.setBool(AppConstants.isSubscribedKey, true);

        return response;
      }
    } on DioException catch (e) {
      if (e.response != null) {
        log('verify subscription api status code: ${e.response!.statusCode}');
        log('verify subscription api error: ${e.response}');
        if (e.response!.statusCode == 403) {
          RefreshToken().refreshToken();
          verifySubscription(subscriptionId, mdId, otp);
        }
      }
      return e.response;
    }
    return null;
  }

  String convertToYYYYMMFormat(String inputDate) {
    // Split the input date into month and year parts
    List<String> parts = inputDate.split('/');

    // Extract month and year
    String month = parts[0];
    String year = parts[1];

    // If year is less than 50, it's assumed to be in the 21st century, otherwise it's in the 20th century
    int century = int.parse(year) < 50 ? 2000 : 1900;

    // Combine year and month in YYYYMM format
    String formattedDate = (century + int.parse(year)).toString() + month;

    return formattedDate;
  }
}
