class PaymentMethodModel {
  final String cardNumber;
  final String expiryDate;
  final String cvcNumber;
  final String holderName;

  PaymentMethodModel({
    required this.cardNumber,
    required this.expiryDate,
    required this.cvcNumber,
    required this.holderName,
  });

  Map<String, dynamic> toJson() {
    return {
      'cardNumber': cardNumber,
      'expiryDate': expiryDate,
      'cvcNumber': cvcNumber,
      'holderName': holderName,
    };
  }

  factory PaymentMethodModel.fromJson(Map<String, dynamic> json) {
    return PaymentMethodModel(
      cardNumber: json['cardNumber'],
      expiryDate: json['expiryDate'],
      cvcNumber: json['cvcNumber'],
      holderName: json['holderName'],
    );
  }
}
