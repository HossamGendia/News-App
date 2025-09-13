class ArticleData {
  final String id;
  final String name;
  // final Source source;
  final String title;
  final String author;
  final String description;
  final String url;
  final String urlToImage;
  final String publishedAt;

  ArticleData({
    required this.id,
    // required this.source,
    required this.name,
    required this.title,
    required this.author,
    required this.description,
    required this.url,
    required this.urlToImage,
    required this.publishedAt,
  });

  factory ArticleData.fromJson(Map<String, dynamic> json) => ArticleData(
    id: json["source"]['id'],
    name: json["source"]['name'],
    title: json['title'],
    author: json['author'] ?? "",
    description: json['description'] ?? "",
    url: json['url'],
    urlToImage: json['urlToImage'],
    publishedAt: json['publishedAt'],
    // source: Source.fromJson(json["source"]),
  );
}

// class Source {
//   final String id;
//   final String name;
//
//   Source({required this.id, required this.name});
//
//   factory Source.fromJson(Map<String, dynamic> json) =>
//       Source(id: json['id'], name: json['name']);
// }
