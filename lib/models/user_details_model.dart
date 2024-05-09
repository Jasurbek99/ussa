import 'package:services_app/utils/resources.dart';

class UserDetailsModel {
  final UserModel user;
  final String accessToken;
  final String refreshToken;

  UserDetailsModel({
    required this.user,
    required this.accessToken,
    required this.refreshToken,
  });

  factory UserDetailsModel.fromJson(Map<String, dynamic> json) {
    return UserDetailsModel(
      user: UserModel.fromJson(json['user']),
      accessToken: json['access_token'],
      refreshToken: json['refresh_token'],
    );
  }
}
