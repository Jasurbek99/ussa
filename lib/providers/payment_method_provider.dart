import 'package:services_app/utils/resources.dart';

class PaymentMethodProvider extends ChangeNotifier {
  List<PaymentMethodModel> methods = [];

  addPaymentMethod(PaymentMethodModel method) {
    methods.add(method);
    notifyListeners();
  }
}
