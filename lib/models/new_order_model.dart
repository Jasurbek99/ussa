class NewOrderModel {
  final int userId;
  final String address;
  final List<int> services;
  final DateTime date;
  final int time;
  final String kewWord;

  NewOrderModel({
    required this.userId,
    required this.address,
    required this.services,
    required this.date,
    required this.time,
    required this.kewWord,
  });
}
