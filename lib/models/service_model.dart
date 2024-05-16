import 'package:services_app/utils/resources.dart';

class ServiceModel {
  final int id;
  final Map<String, dynamic> title;
  final String? imagePath;
  final int? parentServiceId;
  final List<SubServiceModel>? children;

  ServiceModel({
    required this.id,
    required this.title,
    required this.imagePath,
    required this.parentServiceId,
    required this.children,
  });

  factory ServiceModel.fromJson(Map<String, dynamic> json) {
    return ServiceModel(
      id: json['id'],
      title: json['title'] ??
          {
            'tk': 'example tk',
            'ru': 'example ru',
            'en': 'example en',
          },
      imagePath: json['image'],
      parentServiceId: json['parent_id'],
      children: json['children'] != null
          ? List.from(
              json['children'].map((json) {
                return SubServiceModel.fromJson(json);
              }),
            )
          : null,
    );
  }
}
