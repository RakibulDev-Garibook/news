import 'package:flutter/material.dart';
import 'package:news/model/news_model.dart';

const List<String> _kSourceAvatarPalette = [
  'E52D27',
  '1D4ED8',
  '059669',
  'D97706',
  '4F46E5',
  '0284C7',
  '111827',
  'BE123C',
];

const List<String> _kDefaultCategories = [
  'All',
  'General',
  'Technology',
  'Business',
  'World',
  'Sports',
  'Science',
  'Health',
  'Regional',
];

const List<String> _kShortMonths = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'May',
  'Jun',
  'Jul',
  'Aug',
  'Sep',
  'Oct',
  'Nov',
  'Dec',
];

const List<String> _kShortWeekdays = [
  'Mon',
  'Tue',
  'Wed',
  'Thu',
  'Fri',
  'Sat',
  'Sun',
];

String extractSourceHostname(String url) {
  final Uri? parsedUri = Uri.tryParse(url);
  if (parsedUri == null || parsedUri.host.isEmpty) {
    return 'source';
  }
  return parsedUri.host.replaceFirst(RegExp(r'^www\.'), '');
}

String displayArticleByline(NewsModel article) {
  final String trimmedAuthor = (article.author ?? '').trim();
  if (trimmedAuthor.isNotEmpty) {
    return trimmedAuthor;
  }
  return extractSourceHostname(article.url);
}

Color sourceAvatarColorForHost(String hostname) {
  int hash = 0;
  for (int i = 0; i < hostname.length; i++) {
    hash = hostname.codeUnitAt(i) + ((hash << 5) - hash);
  }
  final String hex =
      _kSourceAvatarPalette[hash.abs() % _kSourceAvatarPalette.length];
  return Color(int.parse('FF$hex', radix: 16));
}

DateTime? parsePublishedDateTime(String rawPublished) {
  final String normalized = rawPublished
      .trim()
      .replaceFirst(' ', 'T')
      .replaceFirst(RegExp(r'\s*\+0000$'), 'Z');
  return DateTime.tryParse(normalized)?.toLocal();
}

bool isSameCalendarDay(DateTime first, DateTime second) {
  return first.year == second.year &&
      first.month == second.month &&
      first.day == second.day;
}

String formatMonthDay(DateTime date) {
  return '${_kShortMonths[date.month - 1]} ${date.day}';
}

String formatFullDate(DateTime date) {
  return '${_kShortMonths[date.month - 1]} ${date.day}, ${date.year}';
}

String formatWeekdayShort(DateTime date) {
  return _kShortWeekdays[date.weekday - 1];
}

String formatDateBadgeLabel(String rawPublished) {
  final DateTime? parsed = parsePublishedDateTime(rawPublished);
  if (parsed == null) {
    return rawPublished.length >= 10
        ? rawPublished.substring(0, 10)
        : rawPublished;
  }
  if (isSameCalendarDay(parsed, DateTime.now())) {
    return 'Today';
  }
  return formatMonthDay(parsed);
}

String formatRelativeOrDate(String rawPublished) {
  final DateTime? parsed = parsePublishedDateTime(rawPublished);
  if (parsed == null) {
    return rawPublished.length >= 10
        ? rawPublished.substring(0, 10)
        : rawPublished;
  }
  final Duration difference = DateTime.now().difference(parsed);
  if (difference.inMinutes >= 1 && difference.inMinutes < 60) {
    return '${difference.inMinutes}m ago';
  }
  if (difference.inHours >= 1 && difference.inHours < 24) {
    return '${difference.inHours}h ago';
  }
  if (difference.inMinutes >= 0 && difference.inMinutes < 1) {
    return 'Just now';
  }
  return formatMonthDay(parsed);
}

String capitalizeWord(String value) {
  final String trimmed = value.trim();
  if (trimmed.isEmpty) return trimmed;
  return '${trimmed[0].toUpperCase()}${trimmed.substring(1).toLowerCase()}';
}

String primaryCategoryLabel(NewsModel article) {
  if (article.category.isEmpty) return 'General';
  return capitalizeWord(article.category.first);
}

List<String> buildAvailableCategories(List<NewsModel> articles) {
  final List<String> result = List<String>.from(_kDefaultCategories);
  final Set<String> seenLower = result.map((c) => c.toLowerCase()).toSet();

  for (final NewsModel article in articles) {
    for (final String category in article.category) {
      final String normalized = category.trim().toLowerCase();
      if (normalized.isNotEmpty && seenLower.add(normalized)) {
        result.add(capitalizeWord(category));
      }
    }
  }
  return result;
}
