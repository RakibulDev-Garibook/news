import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:news/common/app_colors.dart';
import 'package:news/common/news_formatters.dart';
import 'package:news/features/detail/detail_screen.dart';
import 'package:news/model/news_model.dart';
import 'package:news/core/news_controller.dart';
import 'package:news/core/news_state.dart';

class ExploreScreen extends ConsumerStatefulWidget {
  const ExploreScreen({super.key});

  @override
  ConsumerState<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends ConsumerState<ExploreScreen> {
  final TextEditingController _searchController = TextEditingController();
  DateTime? _selectedDate;
  String _selectedCategory = 'All';
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<(String, String, DateTime?)> _buildStripDates(DateTime today) {
    final List<(String, String, DateTime?)> result = [('All', 'Dates', null)];
    for (int offset = 0; offset < 7; offset++) {
      final DateTime day = today.subtract(Duration(days: offset));
      final String label = offset == 0 ? 'Today' : formatWeekdayShort(day);
      result.add((label, '${day.day}', day));
    }
    return result;
  }

  Future<void> _pickDate(DateTime today) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? today,
      firstDate: DateTime(2020, 1, 1),
      lastDate: today,
      helpText: 'Pick a date from archive',
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.crimsonStart,
              onPrimary: Colors.white,
              onSurface: AppColors.ink,
              surface: Colors.white,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: AppColors.crimsonStart,
                textStyle: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  void _resetFilters() {
    _searchController.clear();
    setState(() {
      _selectedDate = null;
      _selectedCategory = 'All';
      _searchQuery = '';
    });
  }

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
  Widget build(BuildContext context) {
    final NewsState newsState = ref.watch(newsControllerProvider);
    final NewsController newsController =
        ref.read(newsControllerProvider.notifier);

    final DateTime now = DateTime.now();
    final DateTime today = DateTime(now.year, now.month, now.day);
    final List<(String, String, DateTime?)> stripDates =
        _buildStripDates(today);
    final List<String> categories = buildAvailableCategories(newsState.articles);

    final String normalizedQuery = _searchQuery.trim().toLowerCase();
    final String normalizedCategory = _selectedCategory.toLowerCase();

    final List<NewsModel> filteredArticles = newsState.articles.where((article) {
      if (_selectedDate != null) {
        final DateTime? publishedDate = parsePublishedDateTime(article.published);
        if (publishedDate == null ||
            !isSameCalendarDay(publishedDate, _selectedDate!)) {
          return false;
        }
      }

      if (_selectedCategory != 'All') {
        final bool matchesCategory = article.category
            .map((String c) => c.toLowerCase())
            .contains(normalizedCategory);
        if (!matchesCategory) return false;
      }

      if (normalizedQuery.isNotEmpty) {
        final String hostname = extractSourceHostname(article.url);
        final String haystack = [
          article.title,
          article.description,
          article.author ?? '',
          hostname,
          article.category.join(' '),
        ].join(' ').toLowerCase();
        if (!haystack.contains(normalizedQuery)) return false;
      }

      return true;
    }).toList();

    final String sectionTitle = _selectedDate == null
        ? 'Today & Past Editions'
        : isSameCalendarDay(_selectedDate!, today)
            ? 'Today · ${formatFullDate(_selectedDate!)}'
            : 'Edition · ${formatFullDate(_selectedDate!)}';

    final bool isCustomCalendarDate = _selectedDate != null &&
        !stripDates.any(
          (entry) =>
              entry.$3 != null && isSameCalendarDay(entry.$3!, _selectedDate!),
        );

    final bool hasActiveFilters = _selectedDate != null ||
        _selectedCategory != 'All' ||
        normalizedQuery.isNotEmpty;

    return Scaffold(
      backgroundColor: AppColors.canvas,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // Sticky Header Area
            Container(
              decoration: const BoxDecoration(
                color: AppColors.canvas,
                border: Border(
                  bottom: BorderSide(color: Color(0x99E5E7EB)),
                ),
              ),
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(left: 4),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Explore',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.4,
                            color: AppColors.ink,
                            height: 1.15,
                          ),
                        ),
                        Text(
                          'Today & Past Editions',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                            color: AppColors.muted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Search Bar
                  Container(
                    height: 40,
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
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.search_rounded,
                          size: 18,
                          color: Color(0xFF9CA3AF),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            controller: _searchController,
                            onChanged: (String value) {
                              setState(() {
                                _searchQuery = value;
                              });
                            },
                            style: const TextStyle(
                              fontSize: 12.5,
                              color: AppColors.ink,
                            ),
                            decoration: const InputDecoration(
                              isDense: true,
                              border: InputBorder.none,
                              hintText: 'Search today & past editions, domains...',
                              hintStyle: TextStyle(
                                fontSize: 12.5,
                                color: Color(0xFF9CA3AF),
                              ),
                            ),
                          ),
                        ),
                        if (_searchQuery.isNotEmpty)
                          GestureDetector(
                            onTap: () {
                              _searchController.clear();
                              setState(() {
                                _searchQuery = '';
                              });
                            },
                            child: const Icon(
                              Icons.close_rounded,
                              size: 16,
                              color: AppColors.muted,
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Horizontal Date Selector Strip + Pinned Calendar Picker Button
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              for (int i = 0; i < stripDates.length; i++) ...[
                                if (i > 0) const SizedBox(width: 8),
                                _DateStripItem(
                                  day: stripDates[i].$1,
                                  numLabel: stripDates[i].$2,
                                  active: stripDates[i].$3 == null
                                      ? _selectedDate == null
                                      : _selectedDate != null &&
                                          isSameCalendarDay(
                                            stripDates[i].$3!,
                                            _selectedDate!,
                                          ),
                                  onTap: () {
                                    setState(() {
                                      _selectedDate = stripDates[i].$3;
                                    });
                                  },
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        height: 36,
                        width: 1,
                        margin: const EdgeInsets.only(bottom: 1),
                        color: const Color(0xCCE5E7EB),
                      ),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: () => _pickDate(today),
                        child: Column(
                          children: [
                            Text(
                              'Pick',
                              style: TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w500,
                                color: isCustomCalendarDate
                                    ? AppColors.crimsonStart
                                    : const Color(0xFF9CA3AF),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Container(
                              width: 38,
                              height: 38,
                              decoration: BoxDecoration(
                                gradient: isCustomCalendarDate
                                    ? AppColors.crimsonGradient
                                    : null,
                                color: isCustomCalendarDate
                                    ? null
                                    : Colors.white,
                                shape: BoxShape.circle,
                                border: isCustomCalendarDate
                                    ? null
                                    : Border.all(
                                        color: const Color(0xCCE5E7EB),
                                      ),
                                boxShadow: isCustomCalendarDate
                                    ? AppColors.crimsonShadow
                                    : const [
                                        BoxShadow(
                                          color: Color(0x0A111827),
                                          blurRadius: 4,
                                          offset: Offset(0, 1),
                                        ),
                                      ],
                              ),
                              alignment: Alignment.center,
                              child: Icon(
                                Icons.calendar_month_rounded,
                                size: 18,
                                color: isCustomCalendarDate
                                    ? Colors.white
                                    : AppColors.ink,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  // Category Filter Pills
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        for (int i = 0; i < categories.length; i++) ...[
                          if (i > 0) const SizedBox(width: 8),
                          CategoryPill(
                            label: categories[i],
                            active: categories[i] == _selectedCategory,
                            compact: true,
                            onTap: () {
                              setState(() {
                                _selectedCategory = categories[i];
                              });
                            },
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Live News List (Current Date + Past Editions)
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 112),
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(2, 0, 2, 10),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            sectionTitle,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w800,
                              color: AppColors.ink,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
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
                    Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 36,
                        horizontal: 20,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: AppColors.borderLight),
                      ),
                      child: Column(
                        children: [
                          Container(
                            width: 48,
                            height: 48,
                            decoration: const BoxDecoration(
                              color: AppColors.crimsonLight,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.calendar_today_rounded,
                              size: 20,
                              color: AppColors.crimsonStart,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            _selectedDate != null
                                ? 'No stories for ${formatFullDate(_selectedDate!)}'
                                : 'No matching stories yet',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: AppColors.ink,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            hasActiveFilters
                                ? 'Try clearing your search, date, or category filter.'
                                : 'Stories streamed from your WebSocket server will appear here.',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.muted,
                            ),
                          ),
                          if (hasActiveFilters) ...[
                            const SizedBox(height: 16),
                            GestureDetector(
                              onTap: _resetFilters,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 18,
                                  vertical: 10,
                                ),
                                decoration: BoxDecoration(
                                  gradient: AppColors.crimsonGradient,
                                  borderRadius: BorderRadius.circular(999),
                                  boxShadow: AppColors.crimsonShadow,
                                ),
                                child: const Text(
                                  'Reset Filters',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    )
                  else
                    for (int i = 0; i < filteredArticles.length; i++) ...[
                      if (i > 0) const SizedBox(height: 12),
                      _ArchiveCard(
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
        ),
      ),
    );
  }
}

class _DateStripItem extends StatelessWidget {
  const _DateStripItem({
    required this.day,
    required this.numLabel,
    required this.active,
    required this.onTap,
  });

  final String day;
  final String numLabel;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 50,
        child: Column(
          children: [
            Text(
              day,
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                color:
                    active ? AppColors.crimsonStart : const Color(0xFF9CA3AF),
              ),
            ),
            const SizedBox(height: 4),
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                gradient: active ? AppColors.crimsonGradient : null,
                color: active ? null : Colors.white,
                shape: BoxShape.circle,
                border:
                    active ? null : Border.all(color: const Color(0xB3E5E7EB)),
                boxShadow: active ? AppColors.crimsonShadow : null,
              ),
              alignment: Alignment.center,
              child: Text(
                numLabel,
                style: TextStyle(
                  fontSize: numLabel.length > 2 ? 10.5 : 12,
                  fontWeight: FontWeight.w700,
                  color: active ? Colors.white : AppColors.ink,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ArchiveCard extends StatelessWidget {
  const _ArchiveCard({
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
    final String dateLabel = formatDateBadgeLabel(article.published);
    final bool isToday = dateLabel == 'Today';
    final String hostname = extractSourceHostname(article.url);
    final Color avatarColor = sourceAvatarColorForHost(hostname);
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
                width: 86,
                height: 86,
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
                          color: isToday
                              ? AppColors.crimsonLight
                              : AppColors.borderLight,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          dateLabel,
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: isToday
                                ? AppColors.crimsonStart
                                : AppColors.ink,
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
                        onTap: onBookmarkTap,
                        behavior: HitTestBehavior.opaque,
                        child: Padding(
                          padding: const EdgeInsets.all(2),
                          child: Icon(
                            bookmarked
                                ? Icons.bookmark_rounded
                                : Icons.bookmark_border_rounded,
                            size: 17,
                            color: bookmarked
                                ? AppColors.crimsonStart
                                : const Color(0xFF9CA3AF),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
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
                  const SizedBox(height: 4),
                  Text(
                    article.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.muted,
                      height: 1.38,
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
