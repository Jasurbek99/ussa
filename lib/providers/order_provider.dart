import 'package:services_app/models/order_model.dart';
import 'package:services_app/utils/resources.dart';

class OrderProvider extends ChangeNotifier {
  final Dio dio = Dio();
  List<OrderModel> orders = [];
  List<OrderModel> upcoming = [];
  List<OrderModel> completed = [];
  List<OrderModel> declined = [];
  bool isOnProcess = false;

  Future<void> createOrder(NewOrderModel newOrder, List<File> files) async {
    try {
      isOnProcess = true;
      var prefs = await SharedPreferences.getInstance();
      var token = prefs.getString(AppConstants.accessTokenKey);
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
        isOnProcess = false;
        notifyListeners();
        var orderId = response.data['id'];
        if (files.isNotEmpty) {
          saveFiles(orderId, files);
        }
        // print('the order created');
      }
    } on DioException catch (e) {
      isOnProcess = false;
      notifyListeners();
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
          if (files.isNotEmpty)
            {
              await MultipartFile.fromFile(files[0].path, filename: ''),
            },
          if (files.length > 1)
            {
              await MultipartFile.fromFile(files[1].path, filename: ''),
            },
          if (files.length > 2)
            {
              await MultipartFile.fromFile(files[2].path, filename: ''),
            }
        ]
      });
      debugPrint(data.files.toString());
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
        log('save files api status code: ${e.response!.statusCode}');
        log('save files api error: ${e.response}');
        if (e.response!.statusCode == 401) {
          RefreshToken().refreshToken();
          saveFiles(orderId, files);
        }
      }
    }
  }

  getOrders() async {
    try {
      var prefs = await SharedPreferences.getInstance();
      var token = prefs.getString(AppConstants.accessTokenKey);
      var headers = {'Authorization': 'Bearer $token'};
      var response = await dio.request(
        '${AppConstants.hostAPI}/orders/by-user',
        options: Options(
          method: 'GET',
          headers: headers,
        ),
      );

      if (response.statusCode == 200) {
        upcoming.clear();
        completed.clear();
        declined.clear();
        orders = List<OrderModel>.from(response.data.map((order) {
          return OrderModel.fromJson(order);
        }));
        log(orders.length.toString());
        log('orders got');
        for (var order in orders) {
          if (order.status == 1 || order.status == 2) {
            upcoming.add(order);
          } else if (order.status == 3) {
            completed.add(order);
          } else if (order.status == 4) {
            declined.add(order);
          }
        }
        notifyListeners();
      }
    } on DioException catch (e) {
      if (e.response != null) {
        log('get orders api status code: ${e.response!.statusCode}');
        log('get orders api error: ${e.response}');
        if (e.response!.statusCode == 401) {
          RefreshToken().refreshToken().then((value) {
            getOrders();
          });
        }
      }
    }
  }
}
