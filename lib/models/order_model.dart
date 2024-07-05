import 'package:services_app/models/order_service_model.dart';

class OrderModel {
  final int id;
  final String orderNumber;
  final Map<String, dynamic>? worker;
  final DateTime date;
  final String time;
  final int? timeDuration;
  final int status;
  final List<OrderServiceModel> services;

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
  String getServiceName(locale) {
    String s = services[0].tk;
    if (locale == "ru") s = services[0].ru;
    return s;
  }

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'],
      orderNumber: json['order_number'],
      worker: json['worker'],
      date: DateTime.parse(json['date']),
      time: json['time'],
      timeDuration: json['time_duration'],
      status: json['status']['id'],
      services: List<OrderServiceModel>.from(json['services'].map((service) {
        return OrderServiceModel.fromJson(service);
      })),
    );
  }
}
