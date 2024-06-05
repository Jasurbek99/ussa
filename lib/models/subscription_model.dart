class SubscriptionModel {
  final int id;
  final Map<String, dynamic> title;
  final Map<String, dynamic> description;
  // final DateTime? startAt;
  // final DateTime? endAt;
  final String? days;
  final int count;
  final int price;

  SubscriptionModel({
    required this.id,
    required this.title,
    required this.description,
    // required this.startAt,
    // required this.endAt,
    required this.days,
    required this.count,
    required this.price,
  });

  factory SubscriptionModel.fromJson(Map<String, dynamic> json) {
    return SubscriptionModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      // startAt: DateTime.parse(json['start_at'] ?? ""),
      // endAt: DateTime.parse(json['end_at'] ?? ""),
      days: json['days'],
      count: json['count'],
      price: json['price'],
    );
  }
}
