import 'package:services_app/utils/resources.dart';

class UserModel {
  final int id;
  final String phoneNumber;
  final String firstName;
  final String address;
  final String password;
  final SubscriptionModel? subscription;

  UserModel({
    required this.id,
    required this.phoneNumber,
    required this.firstName,
    required this.address,
    required this.password,
    required this.subscription,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['user_id'],
      phoneNumber: json['phone'],
      firstName: json['fullname'],
      address: json['address'],
      subscription: SubscriptionModel.fromJson(
        json['subscription'],
      ),

      /// there is no password field from API, that's why here it is empty
      password: '',
    );
  }
}
