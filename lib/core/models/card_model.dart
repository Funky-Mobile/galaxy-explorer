class CardModel {
  final int id;
  final String imageUrl;
  final String label;
  final String title;
  final String? subtitle;
  final int? totalTours;

  CardModel({required this.id, required this.imageUrl, required this.label, required this.title, this.subtitle, this.totalTours});
}