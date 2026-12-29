import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color canvas = Color(0xFFF7F7F8);
  static const Color ink = Color(0xFF111827);
  static const Color muted = Color(0xFF6B7280);
  static const Color body = Color(0xFF374151);
  static const Color crimsonStart = Color(0xFFE52D27);
  static const Color crimsonEnd = Color(0xFFB31217);
  static const Color crimsonLight = Color(0xFFFEF2F2);
  static const Color emerald = Color(0xFF10B981);
  static const Color border = Color(0xFFE5E7EB);
  static const Color borderLight = Color(0xFFF3F4F6);

  static const LinearGradient crimsonGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [crimsonStart, crimsonEnd],
  );

  static const List<BoxShadow> crimsonShadow = [
    BoxShadow(
      color: Color(0x6BE52D27),
      blurRadius: 20,
      offset: Offset(0, 8),
      spreadRadius: -4,
    ),
  ];

  static const List<BoxShadow> cardShadow = [
    BoxShadow(
      color: Color(0x14111827),
      blurRadius: 24,
      offset: Offset(0, 6),
      spreadRadius: -8,
    ),
  ];

  static const List<BoxShadow> navPillShadow = [
    BoxShadow(
      color: Color(0x29111827),
      blurRadius: 32,
      offset: Offset(0, 12),
      spreadRadius: -6,
    ),
    BoxShadow(
      color: Color(0x0F111827),
      blurRadius: 12,
      offset: Offset(0, 4),
      spreadRadius: -2,
    ),
  ];
}

class CurrentsNetworkImage extends StatelessWidget {
  const CurrentsNetworkImage({
    super.key,
    required this.url,
    this.fit = BoxFit.cover,
    this.compact = false,
  });

  final String url;
  final BoxFit fit;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    if (url.isEmpty || url == 'None') {
      return _buildFallback();
    }
    return Image.network(
      url,
      fit: fit,
      width: double.infinity,
      height: double.infinity,
      errorBuilder: (_, _, _) => _buildFallback(),
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return Container(
          color: const Color(0xFFECEEF1),
          alignment: Alignment.center,
          child: SizedBox(
            width: compact ? 16 : 22,
            height: compact ? 16 : 22,
            child: const CircularProgressIndicator(
              strokeWidth: 2,
              color: Color(0xFFD1D5DB),
            ),
          ),
        );
      },
    );
  }

  Widget _buildFallback() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF1F2937), Color(0xFF111827)],
        ),
      ),
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: compact ? 28 : 44,
            height: compact ? 28 : 44,
            decoration: const BoxDecoration(
              color: Color(0xEBE52D27),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.bolt_rounded,
              color: Colors.white,
              size: compact ? 16 : 24,
            ),
          ),
          if (!compact) ...[
            const SizedBox(height: 8),
            const Text(
              'Currents',
              style: TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 2),
            const Text(
              'No preview image provided',
              style: TextStyle(
                color: Color(0xFF9CA3AF),
                fontSize: 10.5,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class SourceAvatar extends StatelessWidget {
  const SourceAvatar({
    super.key,
    required this.letter,
    required this.color,
    this.size = 28,
    this.fontSize = 11,
  });

  final String letter;
  final Color color;
  final double size;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Text(
        letter,
        style: TextStyle(
          color: Colors.white,
          fontSize: fontSize,
          fontWeight: FontWeight.w700,
          height: 1,
        ),
      ),
    );
  }
}

class CategoryPill extends StatelessWidget {
  const CategoryPill({
    super.key,
    required this.label,
    this.active = false,
    this.compact = false,
    this.onTap,
  });

  final String label;
  final bool active;
  final bool compact;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: compact ? 14 : 16,
          vertical: compact ? 6 : 7,
        ),
        decoration: BoxDecoration(
          gradient: active ? AppColors.crimsonGradient : null,
          color: active ? null : Colors.white,
          borderRadius: BorderRadius.circular(999),
          border: active ? null : Border.all(color: const Color(0xCCE5E7EB)),
          boxShadow: active ? AppColors.crimsonShadow : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: compact ? 11.5 : 12,
            fontWeight: FontWeight.w600,
            color: active ? Colors.white : AppColors.muted,
          ),
        ),
      ),
    );
  }
}
