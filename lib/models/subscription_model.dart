class SubscriptionModel {
  final int id;
  final String title;
  final String description;
  final DateTime startAt;
  final int days;
  final int count;
  final int price;

  SubscriptionModel({
    required this.id,
    required this.title,
    required this.description,
    required this.startAt,
    required this.days,
    required this.count,
    required this.price,
  });

  factory SubscriptionModel.fromJson(Map<String, dynamic> json) {
    return SubscriptionModel(
      id: json['id'],
      title: json['title']['tm'],
      description: json['description']['tm'],
      startAt: DateTime.parse(json['start_at']),
      days: json['days'],
      count: json['count'],
      price: json['price'],
    );
  }
}
