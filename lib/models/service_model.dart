class ServiceModel {
  final int id;
  final String title;
  final String? imagePath;
  final int? parentServiceId;
  final String? children;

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
      title: json['title']['tm'],
      imagePath: json['image_path'],
      parentServiceId: json['parent_service_id'],
      children: null,
    );
  }
}
