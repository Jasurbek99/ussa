import 'package:services_app/utils/resources.dart';

class SubscriptionProvider extends ChangeNotifier {
  final Dio dio = Dio();
  List<SubscriptionModel> subscriptions = [];
  bool isDataGetting = false;

  getSubscriptions() async {
    if (subscriptions.isEmpty) {
      try {
        isDataGetting = true;
        var headers = {'Authorization': AppConstants.bearerToken};
        var response = await dio.request(
          '${AppConstants.hostAPI}/api/subscriptions',
          options: Options(
            method: 'GET',
            headers: headers,
          ),
        );
        if (response.statusCode == 200) {
          print(response.statusCode);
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
}
