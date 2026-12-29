import 'package:flutter/material.dart';
import 'package:news/common/app_colors.dart';
import 'package:news/features/detail/detail_screen.dart';

class SavedScreen extends StatelessWidget {
  const SavedScreen({super.key});

  void _openDetail(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const DetailScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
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
                    child: const Text(
                      '3',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Saved Articles List
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 112),
                children: [
                  _SavedArticleCard(
                    imageUrl:
                        'https://images.unsplash.com/photo-1593941707882-a5bba14938c7?auto=format&fit=crop&w=900&q=80',
                    dateLabel: 'Dec 28',
                    title:
                        'Solid-state battery breakthroughs push EV range past 1,000 miles',
                    host: 'techcrunch.com',
                    avatarLetter: 'T',
                    avatarColor: const Color(0xFF059669),
                    category: 'Technology',
                    onTap: () => _openDetail(context),
                  ),
                  const SizedBox(height: 12),
                  _SavedArticleCard(
                    imageUrl:
                        'https://images.unsplash.com/photo-1579154204601-01588f351e67?auto=format&fit=crop&w=900&q=80',
                    dateLabel: 'Dec 27',
                    title:
                        'Rapid blood screening detects early cardiac inflammation years ahead',
                    host: 'statnews.com',
                    avatarLetter: 'S',
                    avatarColor: const Color(0xFF0284C7),
                    category: 'Health',
                    onTap: () => _openDetail(context),
                  ),
                  const SizedBox(height: 12),
                  _SavedArticleCard(
                    imageUrl:
                        'https://images.unsplash.com/photo-1451187580459-43490279c0fa?auto=format&fit=crop&w=900&q=80',
                    dateLabel: 'Dec 25',
                    title:
                        'Orbital observatory captures unprecedented detail of exoplanet clouds',
                    host: 'science.nasa.gov',
                    avatarLetter: 'S',
                    avatarColor: const Color(0xFF4F46E5),
                    category: 'Science',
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

class _SavedArticleCard extends StatelessWidget {
  const _SavedArticleCard({
    required this.imageUrl,
    required this.dateLabel,
    required this.title,
    required this.host,
    required this.avatarLetter,
    required this.avatarColor,
    required this.category,
    required this.onTap,
  });

  final String imageUrl;
  final String dateLabel;
  final String title;
  final String host;
  final String avatarLetter;
  final Color avatarColor;
  final String category;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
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
                child: CurrentsNetworkImage(url: imageUrl, compact: true),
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
                      const Icon(
                        Icons.share_outlined,
                        size: 15,
                        color: Color(0xFF9CA3AF),
                      ),
                      const SizedBox(width: 8),
                      const Icon(
                        Icons.bookmark_rounded,
                        size: 17,
                        color: AppColors.crimsonStart,
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    title,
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
                        letter: avatarLetter,
                        color: avatarColor,
                        size: 16,
                        fontSize: 8,
                      ),
                      const SizedBox(width: 5),
                      Flexible(
                        child: Text(
                          host,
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
