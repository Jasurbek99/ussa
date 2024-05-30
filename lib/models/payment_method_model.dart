class PaymentMethodModel {
  final String bankType;
  final String cardNumber;
  final String expiryDate;
  final String cvcNumber;
  final String holderName;

  PaymentMethodModel({
    required this.bankType,
    required this.cardNumber,
    required this.expiryDate,
    required this.cvcNumber,
    required this.holderName,
  });

  Map<String, dynamic> toJson() {
    return {
      'bankType': bankType,
      'cardNumber': cardNumber,
      'expiryDate': expiryDate,
      'cvcNumber': cvcNumber,
      'holderName': holderName,
    };
  }

  factory PaymentMethodModel.fromJson(Map<String, dynamic> json) {
    return PaymentMethodModel(
      bankType: json['bankType'] ?? '',
      cardNumber: json['cardNumber'],
      expiryDate: json['expiryDate'],
      cvcNumber: json['cvcNumber'],
      holderName: json['holderName'],
    );
  }
}
