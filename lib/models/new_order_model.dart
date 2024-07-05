class NewOrderModel {
  final int userId;
  final String address;
  final List<int> services;
  final String formattedDate; // "yyyy-MM-dd"
  final int time;
  final String keyWord;
  final String description;

  NewOrderModel(
      {required this.userId,
      required this.address,
      required this.services,
      required this.formattedDate,
      required this.time,
      required this.keyWord,
      required this.description});
}
