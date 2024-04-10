class UserModel {
  final int id;
  final String phoneNumber;
  final String firstName;
  final String lastName;
  final String address;
  final String password;

  UserModel({
    required this.id,
    required this.phoneNumber,
    required this.firstName,
    required this.lastName,
    required this.address,
    required this.password,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['user_id'],
      phoneNumber: json['phone_number'],
      firstName: json['first_name'],
      lastName: json['last_name'],
      address: json['address'],
      password: json['password'],
    );
  }
}
