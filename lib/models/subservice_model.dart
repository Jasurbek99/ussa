class SubServiceModel {
  final int id;
  final String title;
  final int paentId;

  SubServiceModel({
    required this.id,
    required this.title,
    required this.paentId,
  });

  factory SubServiceModel.fromJson(Map<String, dynamic> json) {
    return SubServiceModel(
      id: json['id'],
      title: json['title']['tk'],
      paentId: json['parent_id'],
    );
  }
}
