import 'package:services_app/utils/resources.dart';

class OrderModel {
  final int id;
  final String orderNumber;
  final Map<String, dynamic>? worker;
  final DateTime date;
  final String time;
  final String? timeDuration;
  final int status;
  final List<ServiceModel> services;

  OrderModel({
    required this.id,
    required this.orderNumber,
    required this.worker,
    required this.date,
    required this.time,
    required this.timeDuration,
    required this.status,
    required this.services,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'],
      orderNumber: json['order_number'],
      worker: json['worker'],
      date: DateTime.parse(json['date']),
      time: json['time'],
      timeDuration: json['time_duration'],
      status: json['status']['id'],
      services: List<ServiceModel>.from(json['services'].map((service) {
        return ServiceModel.fromJson(service);
      })),
    );
  }
}
