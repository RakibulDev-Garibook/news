import '../model/news_model.dart';
import 'news_socket_service.dart';

class NewsState {
  const NewsState({
    this.articles = const [],
    this.bookmarkedArticleIds = const {},
    this.connectionStatus = WebSocketConnectionStatus.disconnected,
    this.selectedCategory = 'All',
    this.errorMessage,
  });

  final List<NewsModel> articles;
  final Set<String> bookmarkedArticleIds;
  final WebSocketConnectionStatus connectionStatus;
  final String selectedCategory;
  final String? errorMessage;

  List<NewsModel> get filteredArticles {
    if (selectedCategory == 'All') return articles;
    final String normalizedCategory = selectedCategory.toLowerCase();
    return articles
        .where(
          (NewsModel article) => article.category
              .map((String c) => c.toLowerCase())
              .contains(normalizedCategory),
        )
        .toList();
  }

  List<NewsModel> get savedArticles {
    return articles
        .where((NewsModel article) => bookmarkedArticleIds.contains(article.id))
        .toList();
  }

  NewsState copyWith({
    List<NewsModel>? articles,
    Set<String>? bookmarkedArticleIds,
    WebSocketConnectionStatus? connectionStatus,
    String? selectedCategory,
    String? errorMessage,
  }) {
    return NewsState(
      articles: articles ?? this.articles,
      bookmarkedArticleIds: bookmarkedArticleIds ?? this.bookmarkedArticleIds,
      connectionStatus: connectionStatus ?? this.connectionStatus,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      errorMessage: errorMessage,
    );
  }
}
