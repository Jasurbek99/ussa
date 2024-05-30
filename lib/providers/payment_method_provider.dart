import 'package:services_app/utils/resources.dart';

class PaymentMethodProvider extends ChangeNotifier {
  List<PaymentMethodModel> methods = [];

  getMethods() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    /// Fetch existing card list from shared preferences
    List<String> cardListJson = prefs.getStringList('cardList') ?? [];
    methods = cardListJson
        .map((e) => PaymentMethodModel.fromJson(jsonDecode(e)))
        .toList();
    notifyListeners();
  }

  Future<void> savePaymentCardDetails(PaymentMethodModel method) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    /// Fetch existing card list from shared preferences
    List<String> cardListJson = prefs.getStringList('cardList') ?? [];
    methods = cardListJson
        .map((e) => PaymentMethodModel.fromJson(jsonDecode(e)))
        .toList();

    /// Add the new card to the list
    methods.add(
      PaymentMethodModel(
        bankType: method.bankType,
        cardNumber: method.cardNumber,
        expiryDate: method.expiryDate,
        cvcNumber: method.cvcNumber,
        holderName: method.holderName,
      ),
    );
    notifyListeners();

    /// Save the updated card list back to shared preferences
    prefs.setStringList(
        'cardList', methods.map((e) => jsonEncode(e.toJson())).toList());
  }
}
