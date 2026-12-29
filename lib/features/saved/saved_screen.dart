import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:news/common/app_colors.dart';
import 'package:news/common/news_formatters.dart';
import 'package:news/features/detail/detail_screen.dart';
import 'package:news/model/news_model.dart';
import 'package:news/core/news_controller.dart';

class SavedScreen extends ConsumerWidget {
  const SavedScreen({super.key});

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
    final List<NewsModel> savedArticles = ref.watch(
      newsControllerProvider.select((state) => state.savedArticles),
    );
    final NewsController newsController =
        ref.read(newsControllerProvider.notifier);

    return Scaffold(
      backgroundColor: AppColors.canvas,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // Sticky Header
            Container(
              decoration: const BoxDecoration(
                color: AppColors.canvas,
                border: Border(
                  bottom: BorderSide(color: Color(0x99E5E7EB)),
                ),
              ),
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 14),
              child: Row(
                children: [
                  const Text(
                    'Saved',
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
                      gradient: AppColors.crimsonGradient,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      '${savedArticles.length}',
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const Spacer(),
                  if (savedArticles.isNotEmpty)
                    GestureDetector(
                      onTap: newsController.clearAllBookmarks,
                      child: const Text(
                        'Clear all',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.crimsonStart,
                        ),
                      ),
                    ),
                ],
              ),
            ),

            // Saved Articles List
            Expanded(
              child: savedArticles.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(32, 0, 32, 100),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 64,
                              height: 64,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: const Color(0xCCE5E7EB),
                                ),
                              ),
                              child: const Icon(
                                Icons.bookmark_border_rounded,
                                size: 30,
                                color: Color(0xFFD1D5DB),
                              ),
                            ),
                            const SizedBox(height: 14),
                            const Text(
                              'No saved articles yet',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                color: AppColors.ink,
                              ),
                            ),
                            const SizedBox(height: 6),
                            const Text(
                              'Tap the bookmark icon on any story in Home or Explore to save it here.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 12.5,
                                color: AppColors.muted,
                                height: 1.45,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 112),
                      itemCount: savedArticles.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 12),
                      itemBuilder: (BuildContext context, int index) {
                        final NewsModel article = savedArticles[index];
                        return _SavedArticleCard(
                          article: article,
                          onRemoveTap: () =>
                              newsController.toggleBookmark(article.id),
                          onShareTap: () => _shareArticle(context, article),
                          onTap: () => _openDetail(context, article),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SavedArticleCard extends StatelessWidget {
  const _SavedArticleCard({
    required this.article,
    required this.onRemoveTap,
    required this.onShareTap,
    required this.onTap,
  });

  final NewsModel article;
  final VoidCallback onRemoveTap;
  final VoidCallback onShareTap;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final String hostname = extractSourceHostname(article.url);
    final Color avatarColor = sourceAvatarColorForHost(hostname);
    final String dateLabel = formatDateBadgeLabel(article.published);
    final String category = primaryCategoryLabel(article);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColors.borderLight),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0A111827),
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: SizedBox(
                width: 84,
                height: 80,
                child: CurrentsNetworkImage(
                  url: article.image ?? '',
                  compact: true,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.crimsonLight,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          dateLabel,
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: AppColors.crimsonStart,
                          ),
                        ),
                      ),
                      const Spacer(),
                      GestureDetector(
                        onTap: onShareTap,
                        behavior: HitTestBehavior.opaque,
                        child: const Padding(
                          padding: EdgeInsets.all(2),
                          child: Icon(
                            Icons.share_outlined,
                            size: 15,
                            color: Color(0xFF9CA3AF),
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      GestureDetector(
                        onTap: onRemoveTap,
                        behavior: HitTestBehavior.opaque,
                        child: const Padding(
                          padding: EdgeInsets.all(2),
                          child: Icon(
                            Icons.bookmark_rounded,
                            size: 17,
                            color: AppColors.crimsonStart,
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
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppColors.ink,
                      height: 1.28,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      SourceAvatar(
                        letter: hostname[0].toUpperCase(),
                        color: avatarColor,
                        size: 16,
                        fontSize: 8,
                      ),
                      const SizedBox(width: 5),
                      Flexible(
                        child: Text(
                          hostname,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 10.5,
                            fontWeight: FontWeight.w600,
                            color: AppColors.ink,
                          ),
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4),
                        child: Text(
                          '·',
                          style: TextStyle(
                            fontSize: 10.5,
                            color: AppColors.muted,
                          ),
                        ),
                      ),
                      Text(
                        category,
                        style: const TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w500,
                          color: AppColors.muted,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
