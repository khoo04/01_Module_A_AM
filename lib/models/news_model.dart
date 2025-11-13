class NewsModel {
  final String id;
  final String title;
  final String summary;
  final String image;
  final DateTime publishedAt;
  final List<String> contents;

  NewsModel({
    required this.id,
    required this.title,
    required this.summary,
    required this.image,
    required this.publishedAt,
    required this.contents,
  });

  factory NewsModel.fromJson(Map<String, dynamic> json) {
    return NewsModel(
      id: json['id'],
      title: json['title'],
      summary: json['summary'],
      image: json['image'],
      publishedAt: DateTime.parse(json['published_at']),
      contents: List<String>.from(json['content']),
    );
  }
}
