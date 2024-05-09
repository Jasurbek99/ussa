import 'package:services_app/utils/resources.dart';

class SubscriptionProvider extends ChangeNotifier {
  final Dio dio = Dio();
  List<SubscriptionModel> subscriptions = [];
  bool isDataGetting = false;
  bool isSubscriptionBougth = false;
  bool isBuyingSubscription = false;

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
        print('getSubscription() error: ${e.error}');
        notifyListeners();
      }
    }
  }

  buySubscription(int subscriptionId, PaymentMethodModel method) async {
    try {
      var prefs = await SharedPreferences.getInstance();
      var token = prefs.getString(AppConstants.accessTokenKey);
      var headers = {'Authorization': 'Bearer $token'};
      var formattedDate = convertToYYYYMMFormat(method.expiryDate);
      var data = json.encode({
        "subscription_id": 1,
        "card_type": "halkbank",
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
        log('subscription has been bought');
        prefs.setBool('isSubscribed', true);
      }
    } on DioException catch (e) {
      if (e.response != null) {
        log('buy subscription api status code: ${e.response!.statusCode}');
        log('buy subscription api error: ${e.response}');
        if (e.response!.statusCode == 401) {
          RefreshToken().refreshToken();
          buySubscription(subscriptionId, method);
        }
      }
    }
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
