import 'package:services_app/models/order_model.dart';
import 'package:services_app/utils/resources.dart';

class OrderProvider extends ChangeNotifier {
  final Dio dio = Dio();
  List<OrderModel> orders = [];
  List<OrderModel> upcoming = [];
  List<OrderModel> completed = [];
  List<OrderModel> declined = [];
  bool isOnProcess = false;

  clearData() {
    orders = [];
    upcoming = [];
    completed = [];
    declined = [];
    notifyListeners();
  }

  Map<String, dynamic>? errorMessage;
  Future<bool> createOrder(NewOrderModel newOrder, List<File> files) async {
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
        "description": newOrder.description,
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
        getOrders();
        return true;
        // print('the order created');
      }
    } on DioException catch (e) {
      isOnProcess = false;
      notifyListeners();
      if (e.response != null) {
        log('create order api status code: ${e.response!.statusCode}');
        log('create order api error: ${e.response}');
        errorMessage = e.response?.data['message'];
        if (e.response!.statusCode == 401) {
          RefreshToken().refreshToken();
          createOrder(newOrder, files);
        }
      }
    }
    return false;
  }

  Future<void> saveFiles(int orderId, List<File> files) async {
    try {
      var prefs = await SharedPreferences.getInstance();
      var token = prefs.getString(AppConstants.accessTokenKey);
      var headers = {'Authorization': 'Bearer $token'};
      FormData formData;
      List<dynamic>? documents = [];
      for (int i = 0; i < files.length; i++) {
        String? fileName = files[i].path.split('/').last;
        documents.add(
            await MultipartFile.fromFile(files[i].path, filename: fileName));
      }
      formData = FormData.fromMap({
        'files': documents,
      });
      var response = await dio.request(
        '${AppConstants.hostAPI}/orders/files/$orderId',
        options: Options(
          method: 'POST',
          headers: headers,
        ),
        data: formData,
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

  Future<Response?> declineOrder(int orderId) async {
    try {
      var prefs = await SharedPreferences.getInstance();
      var token = prefs.getString(AppConstants.accessTokenKey);
      var headers = {'Authorization': 'Bearer $token'};
      var response = await dio.request(
        '${AppConstants.hostAPI}/orders/abort/$orderId',
        options: Options(
          method: 'PUT',
          headers: headers,
        ),
      );

      if (response.statusCode == 200) {
        log('$orderId order declined');
        getOrders();
        return response;
      }
    } on DioException catch (e) {
      if (e.response != null) {
        log('save files api status code: ${e.response!.statusCode}');
        log('save files api error: ${e.response}');
        if (e.response!.statusCode == 401) {
          RefreshToken().refreshToken().then(
                (value) => declineOrder(orderId),
              );
        }
      }
      return null;
    }
    return null;
  }

  getOrders({String status = ""}) async {
    try {
      String uri =
          status.isEmpty ? "/orders/by-user" : "/orders/by-user/status/$status";
      var prefs = await SharedPreferences.getInstance();
      var token = prefs.getString(AppConstants.accessTokenKey);
      var headers = {'Authorization': 'Bearer $token'};
      var response = await dio.request(
        '${AppConstants.hostAPI}$uri',
        options: Options(
          method: 'GET',
          headers: headers,
        ),
      );

      if (response.statusCode == 200) {
        upcoming.clear();
        completed.clear();
        declined.clear();
        if (response.data['orders'] != null) {
          orders = List<OrderModel>.from(response.data['orders'].map((order) {
            return OrderModel.fromJson(order);
          }));
        }
        log(orders.length.toString());
        log('orders got');
        for (var order in orders) {
          if (order.status == 1 || order.status == 2 || order.status == 3) {
            upcoming.add(order);
          } else if (order.status == 4) {
            completed.add(order);
          } else if (order.status == 5) {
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
