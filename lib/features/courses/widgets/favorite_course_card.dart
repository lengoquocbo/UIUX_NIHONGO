import 'package:flutter/material.dart';

enum FavoriteCourseTheme { sunrise, sky }

class FavoriteCourseData {
  const FavoriteCourseData({
    required this.title,
    required this.price,
    required this.oldPrice,
    required this.rating,
    required this.badgeText,
    required this.theme,
  });

  final String title;
  final String price;
  final String oldPrice;
  final String rating;
  final String badgeText;
  final FavoriteCourseTheme theme;
}

class FavoriteCourseCard extends StatelessWidget {
  const FavoriteCourseCard({
    super.key,
    required this.data,
    this.onTap,
  });

  final FavoriteCourseData data;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final visual = _themeOf(data.theme);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          width: 146,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFF24262D), width: 1),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 72,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  gradient: LinearGradient(
                    colors: visual.gradient,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      left: 8,
                      top: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF7E25C),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          data.badgeText,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: Colors.black,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      right: 10,
                      bottom: 6,
                      child: Icon(
                        visual.icon,
                        size: 34,
                        color: visual.iconColor,
                      ),
                    ),
                    Positioned(
                      left: 8,
                      bottom: 8,
                      child: Container(
                        width: 34,
                        height: 24,
                        decoration: BoxDecoration(
                          color: const Color(0x26FFFFFF),
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                height: 30,
                child: Text(
                  data.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: const Color(0xFF14161B),
                    fontWeight: FontWeight.w800,
                    height: 1.2,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Text(
                    data.rating,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: const Color(0xFF20242C),
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(width: 4),
                  ...List.generate(
                    5,
                    (_) => const Padding(
                      padding: EdgeInsets.only(right: 1),
                      child: Icon(
                        Icons.star_rounded,
                        color: Color(0xFFF4C931),
                        size: 12,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Text(
                    data.price,
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: const Color(0xFF17191E),
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    data.oldPrice,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: const Color(0xFF8E9197),
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  _FavoriteVisual _themeOf(FavoriteCourseTheme theme) {
    switch (theme) {
      case FavoriteCourseTheme.sunrise:
        return const _FavoriteVisual(
          gradient: [Color(0xFF6590D6), Color(0xFFF0CBAA)],
          icon: Icons.temple_buddhist_rounded,
          iconColor: Color(0xFF8A3D2E),
        );
      case FavoriteCourseTheme.sky:
        return const _FavoriteVisual(
          gradient: [Color(0xFFABD0F7), Color(0xFF4F6DB2)],
          icon: Icons.school_rounded,
          iconColor: Color(0xFF223C75),
        );
    }
  }
}

class _FavoriteVisual {
  const _FavoriteVisual({
    required this.gradient,
    required this.icon,
    required this.iconColor,
  });

  final List<Color> gradient;
  final IconData icon;
  final Color iconColor;
}
