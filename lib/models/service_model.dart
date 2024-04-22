import 'package:services_app/utils/resources.dart';

class ServiceModel {
  final int id;
  final String title;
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
      title: json['title']['tk'],
      imagePath: json['image_path'],
      parentServiceId: json['parent_service_id'],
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
