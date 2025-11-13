class HistoryModel {
  final int year;
  final String host;
  final String title;
  final String description;
  bool isActive;

  HistoryModel({
    required this.year,
    required this.host,
    required this.title,
    required this.description,
    this.isActive = false,
  });

  factory HistoryModel.fromJson(Map<String, dynamic> json) {
    return HistoryModel(
      year: json['year'],
      host: json['host'],
      title: json['title'],
      description: json['description'],
    );
  }
}
