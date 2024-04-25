import 'package:services_app/utils/resources.dart';

class OrderProvider extends ChangeNotifier {
  final Dio dio = Dio();
  Future<void> createOrder(NewOrderModel newOrder) async {
    try {
      var headers = {'Content-Type': 'application/json'};
      var data = json.encode({
        "user_id": newOrder.userId,
        "address": newOrder.address,
        "services": newOrder.services,
        "date": newOrder.date.toIso8601String(),
        "time": newOrder.time,
        "secret_word": newOrder.kewWord,
      });
      var response = await dio.request(
        '${AppConstants.hostAPI}/orders',
        options: Options(
          method: 'POST',
          headers: headers,
        ),
        data: data,
      );

      if (response.statusCode == 200) {
        print('the order created');
      }
    } on DioException catch (e) {
      print('create order api error: ${e.error}');
    }
  }
}
