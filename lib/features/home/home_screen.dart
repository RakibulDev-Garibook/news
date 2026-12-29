import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:news/common/app_colors.dart';
import 'package:news/common/news_formatters.dart';
import 'package:news/features/detail/detail_screen.dart';
import 'package:news/model/news_model.dart';
import 'package:news/core/news_controller.dart';
import 'package:news/core/news_socket_service.dart';
import 'package:news/core/news_state.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  void _openDetail(BuildContext context, NewsModel article) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => DetailScreen(article: article)),
    );
  }

  void _shareArticle(BuildContext context, NewsModel article) {
    Clipboard.setData(
      ClipboardData(text: '${article.title} — ${article.url}'),
    );
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          content: Text('Link copied to clipboard'),
          duration: Duration(milliseconds: 1600),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final NewsState newsState = ref.watch(newsControllerProvider);
    final NewsController newsController =
        ref.read(newsControllerProvider.notifier);

    final List<String> categories = buildAvailableCategories(newsState.articles);
    final List<NewsModel> filteredArticles = newsState.filteredArticles;
    final String todayLabel = formatMonthDay(DateTime.now());

    return Scaffold(
      backgroundColor: AppColors.canvas,
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.only(bottom: 112),
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 14),
              child: Row(
                children: [
                  const Text(
                    'Currents',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.4,
                      color: AppColors.ink,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppColors.crimsonLight,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      todayLabel,
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: AppColors.crimsonStart,
                      ),
                    ),
                  ),
                  const Spacer(),
                  _ConnectionStatusPill(
                    status: newsState.connectionStatus,
                    onTap: newsController.reconnect,
                  ),
                ],
              ),
            ),

            // Category Filter Pills
            Container(
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: const BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: Color(0x80E5E7EB)),
                ),
              ),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    for (int i = 0; i < categories.length; i++) ...[
                      if (i > 0) const SizedBox(width: 8),
                      CategoryPill(
                        label: categories[i],
                        active: categories[i] == newsState.selectedCategory,
                        onTap: () =>
                            newsController.selectCategory(categories[i]),
                      ),
                    ],
                  ],
                ),
              ),
            ),

            // Latest Today Section Header
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 14, 18, 12),
              child: Row(
                children: [
                  const Text(
                    'Latest Today',
                    style: TextStyle(
                      fontSize: 15.5,
                      fontWeight: FontWeight.w800,
                      color: AppColors.ink,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '${filteredArticles.length} ${filteredArticles.length == 1 ? 'story' : 'stories'}',
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: AppColors.muted,
                    ),
                  ),
                ],
              ),
            ),

            if (filteredArticles.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: _HomeEmptyState(
                  selectedCategory: newsState.selectedCategory,
                  connectionStatus: newsState.connectionStatus,
                  onResetCategory: () => newsController.selectCategory('All'),
                  onReconnect: newsController.reconnect,
                ),
              )
            else ...[
              // Hero Overlay Story Card (first article)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: _HeroArticleCard(
                  article: filteredArticles.first,
                  bookmarked: newsState.bookmarkedArticleIds
                      .contains(filteredArticles.first.id),
                  onBookmarkTap: () =>
                      newsController.toggleBookmark(filteredArticles.first.id),
                  onShareTap: () =>
                      _shareArticle(context, filteredArticles.first),
                  onTap: () => _openDetail(context, filteredArticles.first),
                ),
              ),

              if (filteredArticles.length > 1) ...[
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    children: [
                      for (int i = 1; i < filteredArticles.length; i++) ...[
                        if (i > 1) const SizedBox(height: 16),
                        _FeedArticleCard(
                          article: filteredArticles[i],
                          bookmarked: newsState.bookmarkedArticleIds
                              .contains(filteredArticles[i].id),
                          onBookmarkTap: () => newsController
                              .toggleBookmark(filteredArticles[i].id),
                          onShareTap: () =>
                              _shareArticle(context, filteredArticles[i]),
                          onTap: () =>
                              _openDetail(context, filteredArticles[i]),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }
}

class _ConnectionStatusPill extends StatelessWidget {
  const _ConnectionStatusPill({
    required this.status,
    required this.onTap,
  });

  final WebSocketConnectionStatus status;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final (String label, Color dotColor) = switch (status) {
      WebSocketConnectionStatus.connected => ('Live', AppColors.emerald),
      WebSocketConnectionStatus.connecting =>
        ('Connecting', const Color(0xFFF59E0B)),
      WebSocketConnectionStatus.reconnecting =>
        ('Reconnecting', const Color(0xFFF59E0B)),
      WebSocketConnectionStatus.disconnected =>
        ('Offline', const Color(0xFF9CA3AF)),
    };

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: const Color(0xCCE5E7EB)),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0A111827),
              blurRadius: 4,
              offset: Offset(0, 1),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 7,
              height: 7,
              decoration: BoxDecoration(
                color: dotColor,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: const TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w600,
                color: AppColors.muted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeEmptyState extends StatelessWidget {
  const _HomeEmptyState({
    required this.selectedCategory,
    required this.connectionStatus,
    required this.onResetCategory,
    required this.onReconnect,
  });

  final String selectedCategory;
  final WebSocketConnectionStatus connectionStatus;
  final VoidCallback onResetCategory;
  final VoidCallback onReconnect;

  @override
  Widget build(BuildContext context) {
    final bool isConnecting =
        connectionStatus == WebSocketConnectionStatus.connecting ||
            connectionStatus == WebSocketConnectionStatus.reconnecting;
    final bool isFiltered = selectedCategory != 'All';

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Column(
        children: [
          if (isConnecting && !isFiltered)
            const SizedBox(
              width: 28,
              height: 28,
              child: CircularProgressIndicator(
                strokeWidth: 2.6,
                color: AppColors.crimsonStart,
              ),
            )
          else
            Container(
              width: 48,
              height: 48,
              decoration: const BoxDecoration(
                color: AppColors.crimsonLight,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.bolt_rounded,
                size: 24,
                color: AppColors.crimsonStart,
              ),
            ),
          const SizedBox(height: 12),
          Text(
            isFiltered
                ? 'No $selectedCategory stories yet'
                : 'Waiting for live news',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 14.5,
              fontWeight: FontWeight.w700,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            isFiltered
                ? 'Try switching back to All to see incoming live headlines.'
                : 'New stories pushed from your WebSocket server will appear here automatically.',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.muted,
            ),
          ),
          const SizedBox(height: 16),
          GestureDetector(
            onTap: isFiltered ? onResetCategory : onReconnect,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              decoration: BoxDecoration(
                gradient: AppColors.crimsonGradient,
                borderRadius: BorderRadius.circular(999),
                boxShadow: AppColors.crimsonShadow,
              ),
              child: Text(
                isFiltered ? 'Show All Stories' : 'Reconnect',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroArticleCard extends StatelessWidget {
  const _HeroArticleCard({
    required this.article,
    required this.bookmarked,
    required this.onBookmarkTap,
    required this.onShareTap,
    required this.onTap,
  });

  final NewsModel article;
  final bool bookmarked;
  final VoidCallback onBookmarkTap;
  final VoidCallback onShareTap;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final String hostname = extractSourceHostname(article.url);
    final Color avatarColor = sourceAvatarColorForHost(hostname);
    final String category = primaryCategoryLabel(article).toUpperCase();

    return GestureDetector(
      onTap: onTap,
      child: AspectRatio(
        aspectRatio: 16 / 10,
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.ink,
            borderRadius: BorderRadius.circular(24),
            boxShadow: const [
              BoxShadow(
                color: Color(0x26111827),
                blurRadius: 16,
                offset: Offset(0, 6),
              ),
            ],
          ),
          clipBehavior: Clip.antiAlias,
          child: Stack(
            fit: StackFit.expand,
            children: [
              CurrentsNetworkImage(url: article.image ?? ''),
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      Color(0xE6000000),
                      Color(0x59000000),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
              Positioned(
                top: 12,
                right: 12,
                child: Row(
                  children: [
                    _FrostedIconBtn(
                      icon: Icons.share_outlined,
                      onTap: onShareTap,
                    ),
                    const SizedBox(width: 6),
                    _FrostedIconBtn(
                      icon: bookmarked
                          ? Icons.bookmark_rounded
                          : Icons.bookmark_border_rounded,
                      iconColor:
                          bookmarked ? AppColors.crimsonStart : Colors.white,
                      onTap: onBookmarkTap,
                    ),
                  ],
                ),
              ),
              Positioned(
                left: 16,
                right: 16,
                bottom: 14,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        SourceAvatar(
                          letter: hostname[0].toUpperCase(),
                          color: avatarColor,
                          size: 24,
                          fontSize: 10,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                hostname,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  height: 1.1,
                                ),
                              ),
                              Text(
                                formatRelativeOrDate(article.published),
                                style: const TextStyle(
                                  color: Color(0xCCFFFFFF),
                                  fontSize: 10,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0x33FFFFFF),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            category,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 9.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      article.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15.5,
                        fontWeight: FontWeight.w700,
                        height: 1.28,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FrostedIconBtn extends StatelessWidget {
  const _FrostedIconBtn({
    required this.icon,
    this.iconColor = Colors.white,
    required this.onTap,
  });

  final IconData icon;
  final Color iconColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: const Color(0x40FFFFFF),
          shape: BoxShape.circle,
          border: Border.all(color: const Color(0x4DFFFFFF)),
        ),
        child: Icon(icon, color: iconColor, size: 16),
      ),
    );
  }
}

class _FeedArticleCard extends StatelessWidget {
  const _FeedArticleCard({
    required this.article,
    required this.bookmarked,
    required this.onBookmarkTap,
    required this.onShareTap,
    required this.onTap,
  });

  final NewsModel article;
  final bool bookmarked;
  final VoidCallback onBookmarkTap;
  final VoidCallback onShareTap;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final String hostname = extractSourceHostname(article.url);
    final Color avatarColor = sourceAvatarColorForHost(hostname);
    final String category = primaryCategoryLabel(article).toUpperCase();

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AppColors.borderLight),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0D111827),
              blurRadius: 10,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                SourceAvatar(
                  letter: hostname[0].toUpperCase(),
                  color: avatarColor,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        hostname,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          color: AppColors.ink,
                          height: 1.1,
                        ),
                      ),
                      Text(
                        formatRelativeOrDate(article.published),
                        style: const TextStyle(
                          fontSize: 10.5,
                          color: AppColors.muted,
                        ),
                      ),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: onShareTap,
                  behavior: HitTestBehavior.opaque,
                  child: const Padding(
                    padding: EdgeInsets.all(4),
                    child: Icon(
                      Icons.share_outlined,
                      size: 18,
                      color: AppColors.muted,
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                GestureDetector(
                  onTap: onBookmarkTap,
                  behavior: HitTestBehavior.opaque,
                  child: Padding(
                    padding: const EdgeInsets.all(4),
                    child: Icon(
                      bookmarked
                          ? Icons.bookmark_rounded
                          : Icons.bookmark_border_rounded,
                      size: 19,
                      color:
                          bookmarked ? AppColors.crimsonStart : AppColors.muted,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              article.title,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: AppColors.ink,
                height: 1.32,
              ),
            ),
            const SizedBox(height: 8),
            AspectRatio(
              aspectRatio: 16 / 9,
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.borderLight,
                  borderRadius: BorderRadius.circular(16),
                ),
                clipBehavior: Clip.antiAlias,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    CurrentsNetworkImage(url: article.image ?? ''),
                    Positioned(
                      left: 12,
                      bottom: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0x80000000),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          category,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.4,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              article.description,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 12.5,
                color: AppColors.muted,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
