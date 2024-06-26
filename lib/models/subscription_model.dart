import 'package:services_app/utils/resources.dart';

class SubscriptionModel {
  final int id;
  final Map<String, dynamic> title;
  final Map<String, dynamic> description;
  // final DateTime? startAt;
  // final DateTime? endAt;
  final String? days;
  final int count;
  final int price;
  final String endDate;
  final int amountOfUse;

  SubscriptionModel({
    required this.id,
    required this.title,
    required this.description,
    // required this.startAt,
    // required this.endAt,
    required this.days,
    required this.count,
    required this.price,
    this.endDate = "",
    this.amountOfUse = 0,
  });

  factory SubscriptionModel.fromJson(Map<String, dynamic> json) {
    return SubscriptionModel(
        id: json['id'],
        title: json['title'],
        description: json['description'],
        // startAt: DateTime.parse(json['start_at'] ?? ""),
        // endAt: DateTime.parse(json['end_at'] ?? ""),
        days: json['days'],
        count: json['count'] ?? 0,
        price: json['price'],
        amountOfUse: json['amount_of_use'] ?? 0,
        endDate: json['subscription_end_date'] ?? "");
  }
  String untilTime() {
    final DateFormat format = DateFormat('dd-MM-yyyy HH:mm:ss');
    final DateTime targetDate = format.parse(endDate);
    final DateTime now = DateTime.now();
    final Duration difference = targetDate.difference(now);

    final int days = difference.inDays;
    final int hours = difference.inHours % 24;
    return "$days ${LocaleKeys.day.tr()} $hours ${LocaleKeys.hour.tr()}";
  }
}
