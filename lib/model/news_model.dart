class NewsModel {
  final String id;
  final String title;
  final String description;
  final String url;
  final String? author;
  final String? image;
  final String? language;
  final List<String> category;
  final List<String> sourceCategory;
  final String published;

  NewsModel({
    required this.id,
    required this.title,
    required this.description,
    required this.url,
    this.author,
    this.image,
    this.language,
    this.category = const [],
    this.sourceCategory = const [],
    required this.published,
  });

  factory NewsModel.fromJson(Map<String, dynamic> json) {
    return NewsModel(
      id: (json['id'] ?? '').toString(),
      title: (json['title'] ?? '').toString(),
      description: (json['description'] ?? json['body'] ?? '').toString(),
      url: (json['url'] ?? '').toString(),
      author: json['author']?.toString(),
      image: json['image']?.toString(),
      language: json['language']?.toString(),
      category: _parseStringList(json['category']),
      sourceCategory: _parseStringList(json['source_category']),
      published: (json['published'] ?? json['publishedAt'] ?? '').toString(),
    );
  }

  static List<String> _parseStringList(Object? rawValue) {
    if (rawValue is List) {
      return rawValue.map((Object? item) => item.toString()).toList();
    }
    if (rawValue is String && rawValue.trim().isNotEmpty) {
      return <String>[rawValue.trim()];
    }
    return const <String>[];
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'url': url,
      'author': author,
      'image': image,
      'language': language,
      'category': category,
      'source_category': sourceCategory,
      'published': published,
    };
  }
}