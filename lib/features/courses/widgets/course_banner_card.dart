import 'package:flutter/material.dart';

class CourseBannerCard extends StatelessWidget {
  const CourseBannerCard({
    super.key,
    this.onTap,
  });

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D000000),
            blurRadius: 12,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Limited time offred',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: const Color(0xFF28282D),
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '30%',
                  style: theme.textTheme.displaySmall?.copyWith(
                    color: const Color(0xFFEA1C37),
                    fontWeight: FontWeight.w900,
                    height: 0.9,
                  ),
                ),
                Text(
                  'for all courses',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: const Color(0xFF5B5F69),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 14),
                Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: onTap,
                    borderRadius: BorderRadius.circular(999),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFD3143A),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        'Get Offer Now',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          const _MascotArt(),
        ],
      ),
    );
  }
}

class _MascotArt extends StatelessWidget {
  const _MascotArt();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 118,
      height: 120,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            bottom: 6,
            child: Container(
              width: 94,
              height: 18,
              decoration: BoxDecoration(
                color: const Color(0x11000000),
                borderRadius: BorderRadius.circular(999),
              ),
            ),
          ),
          Positioned(
            right: 0,
            top: 8,
            child: Icon(
              Icons.auto_awesome,
              color: const Color(0xFFF7D352),
              size: 16,
            ),
          ),
          Positioned(
            left: 6,
            top: 2,
            child: Transform.rotate(
              angle: -0.2,
              child: Container(
                width: 42,
                height: 14,
                decoration: BoxDecoration(
                  color: const Color(0xFF3B2C2A),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ),
          Positioned(
            left: 16,
            top: 12,
            child: Transform.rotate(
              angle: -0.2,
              child: Container(
                width: 54,
                height: 18,
                decoration: BoxDecoration(
                  color: const Color(0xFF3B2C2A),
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
            ),
          ),
          Positioned(
            top: 20,
            child: Container(
              width: 84,
              height: 84,
              decoration: BoxDecoration(
                color: const Color(0xFFAE4F43),
                borderRadius: BorderRadius.circular(28),
              ),
              child: Stack(
                children: [
                  Positioned(left: 8, top: 2, child: _Ear()),
                  Positioned(right: 8, top: 2, child: _Ear()),
                  Positioned(
                    left: 10,
                    right: 10,
                    top: 16,
                    bottom: 14,
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFF8E382F),
                        borderRadius: BorderRadius.circular(28),
                      ),
                      child: Stack(
                        children: [
                          Positioned(
                            left: 14,
                            top: 18,
                            child: _Eye(),
                          ),
                          Positioned(
                            right: 14,
                            top: 18,
                            child: _Eye(),
                          ),
                          Positioned(
                            left: 18,
                            right: 18,
                            bottom: 10,
                            child: Container(
                              height: 20,
                              decoration: BoxDecoration(
                                color: const Color(0xFFF6E4D7),
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: const Center(
                                child: Icon(
                                  Icons.favorite_rounded,
                                  size: 12,
                                  color: Color(0xFF5A3A30),
                                ),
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
          ),
          Positioned(
            right: 10,
            bottom: 16,
            child: Transform.rotate(
              angle: 0.6,
              child: Container(
                width: 26,
                height: 12,
                decoration: BoxDecoration(
                  color: const Color(0xFFA65242),
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Ear extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 18,
      height: 18,
      decoration: BoxDecoration(
        color: const Color(0xFF8E382F),
        borderRadius: BorderRadius.circular(7),
      ),
      child: Center(
        child: Container(
          width: 8,
          height: 8,
          decoration: const BoxDecoration(
            color: Color(0xFFF6E4D7),
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }
}

class _Eye extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 8,
      height: 8,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Container(
          width: 4,
          height: 4,
          decoration: const BoxDecoration(
            color: Colors.black,
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }
}
