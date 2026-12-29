import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:news/common/app_colors.dart';
import 'package:news/common/news_formatters.dart';
import 'package:news/model/news_model.dart';
import 'package:news/core/news_controller.dart';

class DetailScreen extends ConsumerWidget {
  const DetailScreen({super.key, required this.article});

  final NewsModel article;

  void _copyToClipboard(BuildContext context, String text, String message) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          duration: const Duration(milliseconds: 1600),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final double topPadding = MediaQuery.of(context).padding.top;
    final bool isBookmarked = ref.watch(
      newsControllerProvider.select(
        (state) => state.bookmarkedArticleIds.contains(article.id),
      ),
    );
    final NewsController newsController =
        ref.read(newsControllerProvider.notifier);

    final String hostname = extractSourceHostname(article.url);
    final String byline = displayArticleByline(article);
    final Color avatarColor = sourceAvatarColorForHost(hostname);
    final String categoryLabel = primaryCategoryLabel(article).toUpperCase();
    final String languageLabel =
        (article.language ?? 'en').trim().toUpperCase();
    final DateTime? parsedDate = parsePublishedDateTime(article.published);
    final String dateLabel = parsedDate != null
        ? formatFullDate(parsedDate)
        : (article.published.length >= 10
            ? article.published.substring(0, 10)
            : article.published);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Full-bleed Hero Image
            AspectRatio(
              aspectRatio: 4 / 3,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  CurrentsNetworkImage(url: article.image ?? ''),
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0x8C000000),
                          Colors.transparent,
                          Color(0xCC000000),
                        ],
                      ),
                    ),
                  ),

                  // Top Overlay Actions (Back, Bookmark, Share)
                  Positioned(
                    top: topPadding + 10,
                    left: 16,
                    right: 16,
                    child: Row(
                      children: [
                        _OverlayCircleButton(
                          icon: Icons.chevron_left_rounded,
                          iconSize: 24,
                          onTap: () => Navigator.of(context).pop(),
                        ),
                        const Spacer(),
                        _OverlayCircleButton(
                          icon: isBookmarked
                              ? Icons.bookmark_rounded
                              : Icons.bookmark_border_rounded,
                          iconColor: isBookmarked
                              ? AppColors.crimsonStart
                              : Colors.white,
                          onTap: () =>
                              newsController.toggleBookmark(article.id),
                        ),
                        const SizedBox(width: 8),
                        _OverlayCircleButton(
                          icon: Icons.share_outlined,
                          onTap: () => _copyToClipboard(
                            context,
                            '${article.title} — ${article.url}',
                            'Link copied to clipboard',
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Category & Language Chips
                  Positioned(
                    left: 20,
                    right: 20,
                    bottom: 34,
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            gradient: AppColors.crimsonGradient,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            categoryLabel,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0x33FFFFFF),
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(color: const Color(0x4DFFFFFF)),
                          ),
                          child: Text(
                            languageLabel,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Overlapping Rounded White Content Sheet
            Transform.translate(
              offset: const Offset(0, -22),
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
                ),
                padding: const EdgeInsets.fromLTRB(20, 22, 20, 44),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Text(
                      article.title,
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w800,
                        height: 1.32,
                        letterSpacing: -0.3,
                        color: AppColors.ink,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Publisher Row
                    Container(
                      padding: const EdgeInsets.only(bottom: 16),
                      decoration: const BoxDecoration(
                        border: Border(
                          bottom: BorderSide(color: AppColors.borderLight),
                        ),
                      ),
                      child: Row(
                        children: [
                          SourceAvatar(
                            letter: byline[0].toUpperCase(),
                            color: avatarColor,
                            size: 36,
                            fontSize: 14,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  byline,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.ink,
                                  ),
                                ),
                                Text(
                                  dateLabel,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.muted,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Description Summary
                    Text(
                      article.description,
                      style: const TextStyle(
                        fontSize: 14.5,
                        height: 1.72,
                        color: AppColors.body,
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Read Full Article Button (copies article URL)
                    GestureDetector(
                      onTap: () => _copyToClipboard(
                        context,
                        article.url,
                        'Article URL copied to clipboard',
                      ),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        decoration: BoxDecoration(
                          gradient: AppColors.crimsonGradient,
                          borderRadius: BorderRadius.circular(999),
                          boxShadow: AppColors.crimsonShadow,
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Read Full Article',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 13.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(width: 8),
                            Icon(
                              Icons.open_in_new_rounded,
                              color: Colors.white,
                              size: 16,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OverlayCircleButton extends StatelessWidget {
  const _OverlayCircleButton({
    required this.icon,
    this.iconSize = 18,
    this.iconColor = Colors.white,
    this.onTap,
  });

  final IconData icon;
  final double iconSize;
  final Color iconColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: const Color(0x33FFFFFF),
          shape: BoxShape.circle,
          border: Border.all(color: const Color(0x4DFFFFFF)),
        ),
        child: Icon(icon, color: iconColor, size: iconSize),
      ),
    );
  }
}
