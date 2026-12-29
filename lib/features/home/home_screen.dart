import 'package:flutter/material.dart';
import 'package:news/common/app_colors.dart';
import 'package:news/common/app_text_style.dart';
import 'package:news/features/detail/detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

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

    return Scaffold(
      backgroundColor: AppColors.canvas,
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.only(bottom: 112),
          children: [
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
                    child: const Text(
                      'Dec 28',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: AppColors.crimsonStart,
                      ),
                    ),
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
                        active: i == 0,
                      ),
                    ],
                  ],
                ),
              ),
            ),

            // Latest Today Section Header
            const Padding(
              padding: EdgeInsets.fromLTRB(18, 14, 18, 12),
              child: Row(
                children: [
                  Text(
                    'Latest Today',
                    style: TextStyle(
                      fontSize: 15.5,
                      fontWeight: FontWeight.w800,
                      color: AppColors.ink,
                    ),
                  ),
                  Spacer(),
                  Text(
                    '5 stories',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: AppColors.muted,
                    ),
                  ),
                ],
              ),
            ),

            // Hero Overlay Story Card
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: _HeroArticleCard(
                imageUrl:
                    'https://eng.belta.by/images/storage/news/with_archive/2026/000019_1798446026_191123_big.jpg',
                host: 'eng.belta.by',
                avatarLetter: 'E',
                avatarColor: const Color(0xFFE52D27),
                timeAgo: '2h ago',
                category: 'GENERAL',
                title:
                    "Lukashenko to children at New Year's event: 'Take the future into your own hands'",
                onTap: () => _openDetail(context),
              ),
            ),

            const SizedBox(height: 16),

            // Standard Today Feed Cards
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  _FeedArticleCard(
                    imageUrl:
                        'https://images.unsplash.com/photo-1529107386315-e1a2ed48a620?auto=format&fit=crop&w=900&q=80',
                    host: 'reuters.com',
                    avatarLetter: 'R',
                    avatarColor: const Color(0xFF1D4ED8),
                    timeAgo: '3h ago',
                    category: 'WORLD',
                    title:
                        'A new wave of climate diplomacy reshapes global energy summits',
                    description:
                        'World leaders convened this morning to finalize accelerated clean-grid investment targets, focusing on cross-border renewable transmission lines and resilient urban infrastructure.',
                    onTap: () => _openDetail(context),
                  ),
                  const SizedBox(height: 16),
                  _FeedArticleCard(
                    imageUrl:
                        'https://images.unsplash.com/photo-1593941707882-a5bba14938c7?auto=format&fit=crop&w=900&q=80',
                    host: 'techcrunch.com',
                    avatarLetter: 'T',
                    avatarColor: const Color(0xFF059669),
                    timeAgo: '5h ago',
                    category: 'TECHNOLOGY',
                    title:
                        'Solid-state battery breakthroughs push EV range past 1,000 miles',
                    description:
                        'Next-generation electrolytes maintain 94% charging efficiency in sub-zero trials, opening the door for commercial electric vehicles built for northern climates by late 2027.',
                    bookmarked: true,
                    onTap: () => _openDetail(context),
                  ),
                  const SizedBox(height: 16),
                  _FeedArticleCard(
                    imageUrl:
                        'https://images.unsplash.com/photo-1611974789855-9c2a0a7236a3?auto=format&fit=crop&w=900&q=80',
                    host: 'bloomberg.com',
                    avatarLetter: 'B',
                    avatarColor: const Color(0xFFD97706),
                    timeAgo: '6h ago',
                    category: 'BUSINESS',
                    title:
                        'Global markets rally as central banks signal steady rate outlook',
                    description:
                        'Equity indices across Asia, Europe, and North America posted steady gains today after policymakers highlighted balanced inflation metrics heading into the new fiscal year.',
                    onTap: () => _openDetail(context),
                  ),
                  const SizedBox(height: 16),
                  _FeedArticleCard(
                    imageUrl:
                        'https://images.unsplash.com/photo-1508098682722-e99c43a406b2?auto=format&fit=crop&w=900&q=80',
                    host: 'bbc.com',
                    avatarLetter: 'B',
                    avatarColor: const Color(0xFF4F46E5),
                    timeAgo: '8h ago',
                    category: 'SPORTS',
                    title:
                        'Champions chase thrilling finish as late strike seals decisive win',
                    description:
                        'A disciplined high-pressing display in the second half turned the match around in front of a packed stadium, keeping title contenders ahead in the league standings.',
                    onTap: () => _openDetail(context),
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

class _InlineCodeBadge extends StatelessWidget {
  const _InlineCodeBadge({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
      decoration: BoxDecoration(
        color: AppColors.borderLight,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 10.5,
          fontFamily: 'monospace',
          color: AppColors.ink,
        ),
      ),
    );
  }
}

class _BentoTile extends StatelessWidget {
  const _BentoTile({required this.url, required this.onTap});

  final String url;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AspectRatio(
        aspectRatio: 4 / 3,
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.borderLight,
            borderRadius: BorderRadius.circular(12),
          ),
          clipBehavior: Clip.antiAlias,
          child: CurrentsNetworkImage(url: url, compact: true),
        ),
      ),
    );
  }
}

class _HeroArticleCard extends StatelessWidget {
  const _HeroArticleCard({
    required this.imageUrl,
    required this.host,
    required this.avatarLetter,
    required this.avatarColor,
    required this.timeAgo,
    required this.category,
    required this.title,
    required this.onTap,
  });

  final String imageUrl;
  final String host;
  final String avatarLetter;
  final Color avatarColor;
  final String timeAgo;
  final String category;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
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
              CurrentsNetworkImage(url: imageUrl),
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
                    _FrostedIconBtn(icon: Icons.share_outlined),
                    const SizedBox(width: 6),
                    _FrostedIconBtn(icon: Icons.bookmark_border_rounded),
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
                          letter: avatarLetter,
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
                                host,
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
                                timeAgo,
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
                      title,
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
  const _FrostedIconBtn({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: const Color(0x40FFFFFF),
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0x4DFFFFFF)),
      ),
      child: Icon(icon, color: Colors.white, size: 16),
    );
  }
}

class _FeedArticleCard extends StatelessWidget {
  const _FeedArticleCard({
    required this.imageUrl,
    required this.host,
    required this.avatarLetter,
    required this.avatarColor,
    required this.timeAgo,
    required this.category,
    required this.title,
    required this.description,
    this.bookmarked = false,
    required this.onTap,
  });

  final String imageUrl;
  final String host;
  final String avatarLetter;
  final Color avatarColor;
  final String timeAgo;
  final String category;
  final String title;
  final String description;
  final bool bookmarked;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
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
                SourceAvatar(letter: avatarLetter, color: avatarColor),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        host,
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
                        timeAgo,
                        style: const TextStyle(
                          fontSize: 10.5,
                          color: AppColors.muted,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.share_outlined,
                  size: 18,
                  color: AppColors.muted,
                ),
                const SizedBox(width: 12),
                Icon(
                  bookmarked
                      ? Icons.bookmark_rounded
                      : Icons.bookmark_border_rounded,
                  size: 19,
                  color: bookmarked ? AppColors.crimsonStart : AppColors.muted,
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              title,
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
                    CurrentsNetworkImage(url: imageUrl),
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
              description,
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
