import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../model/news_model.dart';
import 'news_socket_service.dart';
import 'news_state.dart';

final Provider<NewsSocketService> newsSocketServiceProvider =
    Provider<NewsSocketService>((Ref ref) {
  final NewsSocketService newsSocketService = NewsSocketService(
    webSocketUrl: 'wss://real-time-websocket-hq69.onrender.com/ws',
  );

  ref.onDispose(newsSocketService.dispose);
  return newsSocketService;
});

final NotifierProvider<NewsController, NewsState> newsControllerProvider =
    NotifierProvider<NewsController, NewsState>(NewsController.new);

class NewsController extends Notifier<NewsState> {
  StreamSubscription<List<NewsModel>>? _newsStreamSubscription;
  StreamSubscription<WebSocketConnectionStatus>?
      _connectionStatusStreamSubscription;

  @override
  NewsState build() {
    final NewsSocketService newsSocketService =
        ref.watch(newsSocketServiceProvider);

    _connectionStatusStreamSubscription =
        newsSocketService.connectionStatusStream.listen(
      _handleConnectionStatusChange,
    );

    _newsStreamSubscription = newsSocketService.newsStream.listen(
      _handleIncomingArticles,
    );

    newsSocketService.connect();

    ref.onDispose(() {
      _newsStreamSubscription?.cancel();
      _connectionStatusStreamSubscription?.cancel();
    });

    return const NewsState();
  }

  void _handleConnectionStatusChange(WebSocketConnectionStatus nextStatus) {
    state = state.copyWith(connectionStatus: nextStatus);
  }

  void _handleIncomingArticles(List<NewsModel> incomingArticles) {
    final Set<String> existingIds = state.articles
        .map((NewsModel existingArticle) => existingArticle.id)
        .toSet();

    final List<NewsModel> newUniqueArticles = <NewsModel>[];
    for (final NewsModel article in incomingArticles) {
      if (existingIds.add(article.id)) {
        newUniqueArticles.add(article);
      }
    }

    if (newUniqueArticles.isEmpty) return;

    state = state.copyWith(
      articles: <NewsModel>[...newUniqueArticles, ...state.articles],
    );
  }

  void selectCategory(String nextCategory) {
    state = state.copyWith(selectedCategory: nextCategory);
  }

  void toggleBookmark(String articleId) {
    final Set<String> updatedIds = Set<String>.from(state.bookmarkedArticleIds);
    if (!updatedIds.add(articleId)) {
      updatedIds.remove(articleId);
    }
    state = state.copyWith(bookmarkedArticleIds: updatedIds);
  }

  void clearAllBookmarks() {
    state = state.copyWith(bookmarkedArticleIds: <String>{});
  }

  void reconnect() {
    final NewsSocketService newsSocketService =
        ref.read(newsSocketServiceProvider);
    newsSocketService.disconnect();
    newsSocketService.connect();
  }
}
