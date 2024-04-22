import 'package:services_app/utils/resources.dart';

class ServiceProvider extends ChangeNotifier {
  final Dio dio = Dio();
  List<ServiceModel> services = [];
  bool isServicesGetting = false;

  getServices() async {
    if (services.isEmpty) {
      try {
        isServicesGetting = true;
        var response = await dio.request(
          '${AppConstants.hostAPI}/services',
          options: Options(
            method: 'GET',
          ),
        );
        if (response.statusCode == 200) {
          services = List<ServiceModel>.from(response.data.map((service) {
            return ServiceModel.fromJson(service);
          }));
          isServicesGetting = false;
          // print(services.length);
          notifyListeners();
        }
      } on DioException catch (e) {
        isServicesGetting = false;
        print('getServices request error ${e.error}');
        notifyListeners();
      }
    }
  }
}
