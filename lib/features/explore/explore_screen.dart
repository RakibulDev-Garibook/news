import 'package:flutter/material.dart';
import 'package:news/features/detail/detail_screen.dart';

import '../../common/app_colors.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  static final DateTime _today = DateTime(2026, 12, 29);

  /// `null` means show all dates (today + previous dates).
  DateTime? _selectedDate;

  static final List<_ExploreNewsItem> _allItems = [
    // Current Date (Dec 29, 2026)
    _ExploreNewsItem(
      date: DateTime(2026, 12, 29),
      dateLabel: 'Today',
      imageUrl:
          'https://images.unsplash.com/photo-1529107386315-e1a2ed48a620?auto=format&fit=crop&w=900&q=80',
      title:
          'A new wave of climate diplomacy reshapes global energy summits',
      description:
          'World leaders convened this morning to finalize accelerated clean-grid investment targets, focusing on cross-border renewable transmission lines.',
      host: 'reuters.com',
      avatarLetter: 'R',
      avatarColor: const Color(0xFF1D4ED8),
      category: 'World',
    ),
    _ExploreNewsItem(
      date: DateTime(2026, 12, 29),
      dateLabel: 'Today',
      imageUrl:
          'https://images.unsplash.com/photo-1593941707882-a5bba14938c7?auto=format&fit=crop&w=900&q=80',
      title:
          'Solid-state battery breakthroughs push EV range past 1,000 miles',
      description:
          'Next-generation electrolytes maintain 94% charging efficiency in sub-zero trials, opening the door for commercial electric vehicles by late 2027.',
      host: 'techcrunch.com',
      avatarLetter: 'T',
      avatarColor: const Color(0xFF059669),
      category: 'Technology',
      bookmarked: true,
    ),
    // Previous Dates (Dec 28 - Dec 23, 2026)
    _ExploreNewsItem(
      date: DateTime(2026, 12, 28),
      dateLabel: 'Dec 28',
      imageUrl:
          'https://images.unsplash.com/photo-1611974789855-9c2a0a7236a3?auto=format&fit=crop&w=900&q=80',
      title:
          'Global markets rally as central banks signal steady rate outlook',
      description:
          'Equity indices across Asia, Europe, and North America posted steady gains after policymakers highlighted balanced inflation metrics.',
      host: 'bloomberg.com',
      avatarLetter: 'B',
      avatarColor: const Color(0xFFD97706),
      category: 'Business',
    ),
    _ExploreNewsItem(
      date: DateTime(2026, 12, 27),
      dateLabel: 'Dec 27',
      imageUrl:
          'https://images.unsplash.com/photo-1579154204601-01588f351e67?auto=format&fit=crop&w=900&q=80',
      title:
          'Rapid blood screening detects early cardiac inflammation years ahead',
      description:
          'Clinical researchers unveiled a point-of-care assay capable of flagging subtle biomarker shifts long before traditional symptoms surface.',
      host: 'statnews.com',
      avatarLetter: 'S',
      avatarColor: const Color(0xFF059669),
      category: 'Health',
      bookmarked: true,
    ),
    _ExploreNewsItem(
      date: DateTime(2026, 12, 27),
      dateLabel: 'Dec 27',
      imageUrl: 'None',
      title:
          'Zero-runtime CSS compilers cut mobile web bundle sizes by 40%',
      description:
          'Frontend engineering teams are adopting build-time styling architectures that dramatically speed up hydration on slower cellular networks.',
      host: 'theverge.com',
      avatarLetter: 'T',
      avatarColor: const Color(0xFF111827),
      category: 'Technology',
    ),
    _ExploreNewsItem(
      date: DateTime(2026, 12, 26),
      dateLabel: 'Dec 26',
      imageUrl:
          'https://images.unsplash.com/photo-1474487548417-781cb71495f3?auto=format&fit=crop&w=900&q=80',
      title:
          'High-speed rail corridor links three major coastal trade hubs',
      description:
          'The newly inaugurated electric rail line cuts freight transit times in half while lowering regional logistics emissions by 18% annually.',
      host: 'ft.com',
      avatarLetter: 'F',
      avatarColor: const Color(0xFF0284C7),
      category: 'Business',
    ),
    _ExploreNewsItem(
      date: DateTime(2026, 12, 25),
      dateLabel: 'Dec 25',
      imageUrl:
          'https://images.unsplash.com/photo-1451187580459-43490279c0fa?auto=format&fit=crop&w=900&q=80',
      title:
          'Orbital observatory captures unprecedented detail of exoplanet clouds',
      description:
          'Astronomers confirmed water-vapor signatures in the upper atmosphere of a temperate rocky planet located 48 light-years from Earth.',
      host: 'science.nasa.gov',
      avatarLetter: 'S',
      avatarColor: const Color(0xFF4F46E5),
      category: 'Science',
      bookmarked: true,
    ),
    _ExploreNewsItem(
      date: DateTime(2026, 12, 24),
      dateLabel: 'Dec 24',
      imageUrl:
          'https://images.unsplash.com/photo-1504711434969-e33886168f5c?auto=format&fit=crop&w=900&q=80',
      title:
          'Lawmakers approve digital privacy safeguards for open AI models',
      description:
          'Bipartisan standards passed requiring clearer training-data disclosures and opt-out protections for independent creators and journalists.',
      host: 'apnews.com',
      avatarLetter: 'A',
      avatarColor: const Color(0xFFBE123C),
      category: 'General',
    ),
    _ExploreNewsItem(
      date: DateTime(2026, 12, 23),
      dateLabel: 'Dec 23',
      imageUrl:
          'https://images.unsplash.com/photo-1461896836934-ffe607ba8211?auto=format&fit=crop&w=900&q=80',
      title:
          'Global marathon record shattered on fast winter city course',
      description:
          'Ideal cool temperatures and steady pacing helped shave 21 seconds off the previous world mark in front of thousands of cheering spectators.',
      host: 'espn.com',
      avatarLetter: 'E',
      avatarColor: const Color(0xFFE52D27),
      category: 'Sports',
    ),
  ];

  static final List<(String, String, DateTime?)> _stripDates = [
    ('All', 'Dates', null),
    ('Today', '29', DateTime(2026, 12, 29)),
    ('Mon', '28', DateTime(2026, 12, 28)),
    ('Sun', '27', DateTime(2026, 12, 27)),
    ('Sat', '26', DateTime(2026, 12, 26)),
    ('Fri', '25', DateTime(2026, 12, 25)),
    ('Thu', '24', DateTime(2026, 12, 24)),
    ('Wed', '23', DateTime(2026, 12, 23)),
  ];

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  String _formatDate(DateTime d) {
    const months = [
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
    return '${months[d.month - 1]} ${d.day}, ${d.year}';
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? _today,
      firstDate: DateTime(2020, 1, 1),
      lastDate: _today,
      helpText: 'Pick a date from archive',
      builder: (context, child) {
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

  void _openDetail(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const DetailScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    const categories = [
      'All',
      'General',
      'Technology',
      'Business',
      'World',
      'Sports',
      'Science',
      'Health',
    ];

    final filteredItems = _selectedDate == null
        ? _allItems
        : _allItems
            .where((item) => _isSameDay(item.date, _selectedDate!))
            .toList();

    final sectionTitle = _selectedDate == null
        ? 'Today & Past Editions'
        : _isSameDay(_selectedDate!, _today)
            ? 'Today · ${_formatDate(_selectedDate!)}'
            : 'Edition · ${_formatDate(_selectedDate!)}';

    final isCustomCalendarDate = _selectedDate != null &&
        !_stripDates.any(
          (entry) => entry.$3 != null && _isSameDay(entry.$3!, _selectedDate!),
        );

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
                  Row(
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
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(color: const Color(0xB3E5E7EB)),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.circle,
                              size: 6,
                              color: AppColors.emerald,
                            ),
                            SizedBox(width: 6),
                            Text(
                              '/v1/search · 598/600',
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                                color: AppColors.muted,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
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
                    child: const Row(
                      children: [
                        Icon(
                          Icons.search_rounded,
                          size: 18,
                          color: Color(0xFF9CA3AF),
                        ),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Search today & past editions, domains...',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12.5,
                              color: Color(0xFF9CA3AF),
                            ),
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
                              for (int i = 0; i < _stripDates.length; i++) ...[
                                if (i > 0) const SizedBox(width: 8),
                                _DateStripItem(
                                  day: _stripDates[i].$1,
                                  numLabel: _stripDates[i].$2,
                                  active: _stripDates[i].$3 == null
                                      ? _selectedDate == null
                                      : _selectedDate != null &&
                                          _isSameDay(
                                            _stripDates[i].$3!,
                                            _selectedDate!,
                                          ),
                                  onTap: () {
                                    setState(() {
                                      _selectedDate = _stripDates[i].$3;
                                    });
                                  },
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      // Divider + Calendar Icon Button
                      Container(
                        height: 36,
                        width: 1,
                        margin: const EdgeInsets.only(bottom: 1),
                        color: const Color(0xCCE5E7EB),
                      ),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: _pickDate,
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
                            active: i == 0,
                            compact: true,
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // News List (Current Date + Past Editions)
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
                          '${filteredItems.length} ${filteredItems.length == 1 ? 'story' : 'stories'}',
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: AppColors.muted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (filteredItems.isEmpty)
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
                            'No static stories for ${_formatDate(_selectedDate!)}',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: AppColors.ink,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Pick another date from the calendar or view all available editions.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.muted,
                            ),
                          ),
                          const SizedBox(height: 16),
                          GestureDetector(
                            onTap: () => setState(() => _selectedDate = null),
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
                                'Show All Dates',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    for (int i = 0; i < filteredItems.length; i++) ...[
                      if (i > 0) const SizedBox(height: 12),
                      _ArchiveCard(
                        item: filteredItems[i],
                        onTap: () => _openDetail(context),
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

class _ExploreNewsItem {
  const _ExploreNewsItem({
    required this.date,
    required this.dateLabel,
    required this.imageUrl,
    required this.title,
    required this.description,
    required this.host,
    required this.avatarLetter,
    required this.avatarColor,
    required this.category,
    this.bookmarked = false,
  });

  final DateTime date;
  final String dateLabel;
  final String imageUrl;
  final String title;
  final String description;
  final String host;
  final String avatarLetter;
  final Color avatarColor;
  final String category;
  final bool bookmarked;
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
    required this.item,
    required this.onTap,
  });

  final _ExploreNewsItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isToday = item.dateLabel == 'Today';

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
                  url: item.imageUrl,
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
                          item.dateLabel,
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
                      const Icon(
                        Icons.share_outlined,
                        size: 15,
                        color: Color(0xFF9CA3AF),
                      ),
                      const SizedBox(width: 8),
                      Icon(
                        item.bookmarked
                            ? Icons.bookmark_rounded
                            : Icons.bookmark_border_rounded,
                        size: 17,
                        color: item.bookmarked
                            ? AppColors.crimsonStart
                            : const Color(0xFF9CA3AF),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Text(
                    item.title,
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
                    item.description,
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
                        letter: item.avatarLetter,
                        color: item.avatarColor,
                        size: 16,
                        fontSize: 8,
                      ),
                      const SizedBox(width: 5),
                      Flexible(
                        child: Text(
                          item.host,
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
                        item.category,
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
