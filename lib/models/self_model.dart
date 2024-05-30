import 'package:services_app/utils/resources.dart';

class SelfModel {
  final int id;
  final String name;
  final String phone;
  final String address;
  final SubscriptionModel? subscription;

  SelfModel({
    required this.id,
    required this.name,
    required this.phone,
    required this.address,
    required this.subscription,
  });

  factory SelfModel.fromJson(Map<String, dynamic> json) {
    return SelfModel(
      id: json['id'],
      name: json['fullname'],
      phone: json['phone'],
      address: json['address'],
      subscription: json['subscription'] != null
          ? SubscriptionModel.fromJson(
              json['subscription'],
            )
          : json['subscription'],
    );
  }
}
