class OrderServiceModel {
  final int id;
  final String tk;
  final String ru;
  final String en;

  OrderServiceModel({
    required this.id,
    required this.tk,
    required this.ru,
    required this.en,
  });

  factory OrderServiceModel.fromJson(Map<String, dynamic> json) {
    return OrderServiceModel(
      id: json['id'],
      tk: json['tk'],
      ru: json['ru'],
      en: json['en'],
    );
  }
}
