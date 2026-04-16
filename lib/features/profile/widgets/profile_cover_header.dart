import 'package:flutter/material.dart';

class ProfileCoverHeader extends StatelessWidget {
  const ProfileCoverHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Column(
        children: [
          Container(
            height: 132,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              gradient: const LinearGradient(
                colors: [Color(0xFF5FA9D3), Color(0xFFA18DBB), Color(0xFFE7A7A7)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x22000000),
                  blurRadius: 14,
                  offset: Offset(0, 8),
                ),
              ],
            ),
            child: Stack(
              children: [
                const Positioned.fill(child: _MountainBackdrop()),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: -22,
                  child: Center(
                    child: Container(
                      width: 88,
                      height: 88,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 3),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x29000000),
                            blurRadius: 10,
                            offset: Offset(0, 4),
                          ),
                        ],
                        gradient: const LinearGradient(
                          colors: [Color(0xFFAD8669), Color(0xFFF1D8C1)],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                      child: Stack(
                        children: [
                          const Center(child: _AvatarCatFace()),
                          Positioned(
                            right: 2,
                            bottom: 6,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFD50032),
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                'PRO',
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 0.3,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Alex',
                style: theme.textTheme.headlineSmall?.copyWith(
                  color: const Color(0xFF231F20),
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MountainBackdrop extends StatelessWidget {
  const _MountainBackdrop();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: Stack(
        children: [
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              height: 52,
              color: const Color(0x33D77F9B),
            ),
          ),
          Positioned(
            left: 84,
            right: 84,
            top: 18,
            child: CustomPaint(
              size: const Size(90, 54),
              painter: _MountainPainter(),
            ),
          ),
          ...List.generate(
            22,
            (index) => Positioned(
              left: (index * 16).toDouble() - 12,
              bottom: 8 + (index.isEven ? 4 : 0),
              child: const _CherryDot(),
            ),
          ),
          ...List.generate(
            12,
            (index) => Positioned(
              right: (index * 8).toDouble() + 4,
              top: (index % 4) * 6.0 + 2,
              child: const _CherryDot(size: 4),
            ),
          ),
        ],
      ),
    );
  }
}

class _MountainPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final mountainPaint = Paint()..color = const Color(0xEDE9E6F1);
    final shadowPaint = Paint()..color = const Color(0x66806F8F);
    final snowPaint = Paint()..color = Colors.white;

    final mountain = Path()
      ..moveTo(0, size.height)
      ..lineTo(size.width * 0.55, 0)
      ..lineTo(size.width, size.height)
      ..close();
    canvas.drawPath(mountain, mountainPaint);

    final shadow = Path()
      ..moveTo(size.width * 0.52, size.height * 0.08)
      ..lineTo(size.width * 0.34, size.height)
      ..lineTo(size.width * 0.75, size.height)
      ..close();
    canvas.drawPath(shadow, shadowPaint);

    final snow = Path()
      ..moveTo(size.width * 0.47, size.height * 0.18)
      ..lineTo(size.width * 0.55, 0)
      ..lineTo(size.width * 0.63, size.height * 0.18)
      ..lineTo(size.width * 0.58, size.height * 0.28)
      ..lineTo(size.width * 0.52, size.height * 0.22)
      ..close();
    canvas.drawPath(snow, snowPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _CherryDot extends StatelessWidget {
  const _CherryDot({this.size = 6});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        color: Color(0xFFF7B3C1),
        shape: BoxShape.circle,
      ),
    );
  }
}

class _AvatarCatFace extends StatelessWidget {
  const _AvatarCatFace();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 58,
      height: 58,
      decoration: const BoxDecoration(
        color: Color(0xFFF4EEE6),
        shape: BoxShape.circle,
      ),
      child: Stack(
        children: [
          Positioned(left: 8, top: 5, child: _CatEar()),
          Positioned(right: 8, top: 5, child: _CatEar()),
          Positioned(
            left: 10,
            right: 10,
            top: 12,
            bottom: 8,
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFFF4EEE6),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Stack(
                children: [
                  Positioned(left: 13, top: 18, child: _CatEye()),
                  Positioned(right: 13, top: 18, child: _CatEye()),
                  Positioned(
                    left: 0,
                    right: 0,
                    top: 28,
                    child: Center(
                      child: Container(
                        width: 10,
                        height: 8,
                        decoration: BoxDecoration(
                          color: const Color(0xFFE2B7B5),
                          borderRadius: BorderRadius.circular(6),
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
    );
  }
}

class _CatEar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: 0.8,
      child: Container(
        width: 14,
        height: 14,
        decoration: BoxDecoration(
          color: const Color(0xFFF4EEE6),
          borderRadius: BorderRadius.circular(4),
        ),
      ),
    );
  }
}

class _CatEye extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 7,
      height: 10,
      decoration: BoxDecoration(
        color: const Color(0xFF8C7C63),
        borderRadius: BorderRadius.circular(999),
      ),
    );
  }
}
