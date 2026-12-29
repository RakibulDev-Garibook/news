import 'package:flutter/material.dart';
import 'package:news/common/app_colors.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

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
                  const CurrentsNetworkImage(
                    url:
                        'https://eng.belta.by/images/storage/news/with_archive/2026/000019_1798446026_191123_big.jpg',
                  ),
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
                        const _OverlayCircleButton(
                          icon: Icons.bookmark_border_rounded,
                        ),
                        const SizedBox(width: 8),
                        const _OverlayCircleButton(
                          icon: Icons.share_outlined,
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
                    const Text(
                      "Lukashenko to children at New Year's event: 'Take the future into your own hands'",
                      style: TextStyle(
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
                      child: const Row(
                        children: [
                          SourceAvatar(
                            letter: 'E',
                            color: AppColors.crimsonStart,
                            size: 36,
                            fontSize: 14,
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'eng.belta.by',
                                  style: TextStyle(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.ink,
                                  ),
                                ),
                                Text(
                                  '2026-12-28',
                                  style: TextStyle(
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
                    const Text(
                      'I know that among you there are those who have found themselves in a very difficult life situation and grew up too early. To them I would like to say the following: take the future into your own hands. There is no other option, the Belarusian leader said.',
                      style: TextStyle(
                        fontSize: 14.5,
                        height: 1.72,
                        color: AppColors.body,
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Read Full Article Button
                    Container(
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
    this.onTap,
  });

  final IconData icon;
  final double iconSize;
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
        child: Icon(icon, color: Colors.white, size: iconSize),
      ),
    );
  }
}

class _MetaRow extends StatelessWidget {
  const _MetaRow({required this.label, required this.trailing});

  final String label;
  final Widget trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
            color: AppColors.muted,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Align(
            alignment: Alignment.centerRight,
            child: trailing,
          ),
        ),
      ],
    );
  }
}
