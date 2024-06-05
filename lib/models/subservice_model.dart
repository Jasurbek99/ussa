class SubServiceModel {
  final int id;
  final Map<String, dynamic> title;
  final int paentId;
  final String? image;

  SubServiceModel({
    required this.id,
    required this.title,
    required this.paentId,
    required this.image,
  });

  factory SubServiceModel.fromJson(Map<String, dynamic> json) {
    return SubServiceModel(
      id: json['id'],
      title: json['title'],
      paentId: json['parent_id'],
      image: json['image'],
    );
  }
}
