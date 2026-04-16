import 'package:flutter/material.dart';

enum CourseThumbTheme { blossom, paper, tech, work, tokyo, ramen, night }

class CourseListItemData {
  const CourseListItemData({
    required this.level,
    required this.title,
    required this.meta,
    required this.progress,
    required this.theme,
  });

  final String level;
  final String title;
  final String meta;
  final double progress;
  final CourseThumbTheme theme;
}

class CourseListTile extends StatelessWidget {
  const CourseListTile({
    super.key,
    required this.data,
    this.onTap,
  });

  final CourseListItemData data;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final visual = _themeOf(data.theme);
    final theme = Theme.of(context);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                gradient: LinearGradient(
                  colors: visual.gradient,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Stack(
                children: [
                  Center(
                    child: Icon(
                      visual.icon,
                      color: visual.iconColor,
                      size: 20,
                    ),
                  ),
                  Positioned(
                    left: 3,
                    top: 3,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 1,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xC6FFFFFF),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Text(
                        data.level,
                        style: const TextStyle(
                          color: Color(0xFF9B2441),
                          fontSize: 7,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: 1),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data.title,
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: const Color(0xFF21242C),
                        fontWeight: FontWeight.w800,
                        height: 1.15,
                      ),
                    ),
                    const SizedBox(height: 7),
                    Container(
                      height: 5,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE0E2E7),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: FractionallySizedBox(
                        widthFactor: data.progress,
                        alignment: Alignment.centerLeft,
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(999),
                            gradient: const LinearGradient(
                              colors: [Color(0xFFE3173A), Color(0xFFFF6D7D)],
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      data.meta,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: const Color(0xFF8E929A),
                        fontWeight: FontWeight.w600,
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

  _ThumbVisual _themeOf(CourseThumbTheme theme) {
    switch (theme) {
      case CourseThumbTheme.blossom:
        return const _ThumbVisual(
          gradient: [Color(0xFFF3D8E1), Color(0xFF9F2647)],
          icon: Icons.school_rounded,
          iconColor: Color(0xFFD96B84),
        );
      case CourseThumbTheme.paper:
        return const _ThumbVisual(
          gradient: [Color(0xFFF9E7E1), Color(0xFFF5B6BA)],
          icon: Icons.article_outlined,
          iconColor: Color(0xFFAD7E76),
        );
      case CourseThumbTheme.tech:
        return const _ThumbVisual(
          gradient: [Color(0xFFFFEAD7), Color(0xFFD6E0F4)],
          icon: Icons.computer_rounded,
          iconColor: Color(0xFF6E7E9C),
        );
      case CourseThumbTheme.work:
        return const _ThumbVisual(
          gradient: [Color(0xFFDDE9DD), Color(0xFFAFC8B0)],
          icon: Icons.business_center_rounded,
          iconColor: Color(0xFF58765D),
        );
      case CourseThumbTheme.tokyo:
        return const _ThumbVisual(
          gradient: [Color(0xFFE7DBF4), Color(0xFFB8A7D9)],
          icon: Icons.apartment_rounded,
          iconColor: Color(0xFF5F4F8E),
        );
      case CourseThumbTheme.ramen:
        return const _ThumbVisual(
          gradient: [Color(0xFFFFDFC7), Color(0xFFEF9A60)],
          icon: Icons.ramen_dining_rounded,
          iconColor: Color(0xFF99511F),
        );
      case CourseThumbTheme.night:
        return const _ThumbVisual(
          gradient: [Color(0xFFD8E0F0), Color(0xFF687EA7)],
          icon: Icons.nightlife_rounded,
          iconColor: Color(0xFF32496F),
        );
    }
  }
}

class _ThumbVisual {
  const _ThumbVisual({
    required this.gradient,
    required this.icon,
    required this.iconColor,
  });

  final List<Color> gradient;
  final IconData icon;
  final Color iconColor;
}
