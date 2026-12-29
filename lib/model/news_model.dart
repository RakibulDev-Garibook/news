class News {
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

  News({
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

  factory News.fromJson(Map<String, dynamic> json) {
    return News(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      url: json['url'] ?? '',
      author: json['author'],
      image: json['image'],
      language: json['language'],
      category: List<String>.from(json['category'] ?? []),
      sourceCategory: List<String>.from(json['source_category'] ?? []),
      published: json['published'] ?? '',
    );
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