import 'package:services_app/utils/resources.dart';

class OrderProvider extends ChangeNotifier {
  final Dio dio = Dio();
  Future<void> createOrder(NewOrderModel newOrder, List<File> files) async {
    try {
      var prefs = await SharedPreferences.getInstance();
      var token = prefs.getString(AppConstants.accessTokenKey);
      log(token!);
      var headers = {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token'
      };
      var data = json.encode({
        "user_id": newOrder.userId,
        "address": newOrder.address,
        "services": newOrder.services,
        "date": newOrder.formattedDate,
        "time": "${newOrder.time}:00",
        "secret_word": newOrder.keyWord,
      });
      var response = await dio.request(
        '${AppConstants.hostAPI}/orders',
        data: data,
        options: Options(
          method: 'POST',
          headers: headers,
        ),
      );
      if (response.statusCode == 201) {
        log('order created');
        var orderId = response.data['id'];
        saveFiles(orderId, files);
        // print('the order created');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        log('create order api status code: ${e.response!.statusCode}');
        log('create order api error: ${e.response}');
        if (e.response!.statusCode == 401) {
          RefreshToken().refreshToken();
          createOrder(newOrder, files);
        }
      }
    }
  }

  Future<void> saveFiles(int orderId, List<File> files) async {
    try {
      var prefs = await SharedPreferences.getInstance();
      var token = prefs.getString(AppConstants.accessTokenKey);
      var headers = {'Authorization': 'Bearer $token'};
      var data = FormData.fromMap({
        'files': [
          await MultipartFile.fromFile(files[0].path, filename: ''),
        ]
      });
      print(data.files);
      var response = await dio.request(
        '${AppConstants.hostAPI}/orders/files/$orderId',
        options: Options(
          method: 'POST',
          headers: headers,
        ),
        data: data,
      );
      log(response.statusCode.toString());
      if (response.statusCode == 200) {
        log('files uploaded');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        log('create order api status code: ${e.response!.statusCode}');
        log('create order api error: ${e.response}');
        if (e.response!.statusCode == 401) {
          RefreshToken().refreshToken();
          saveFiles(orderId, files);
        }
      }
    }
  }
}
