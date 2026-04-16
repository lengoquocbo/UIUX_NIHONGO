import 'package:flutter/material.dart';

class KanjiWritingPracticeData {
  const KanjiWritingPracticeData({
    required this.kanji,
    required this.meaning,
    required this.level,
    required this.strokeCount,
    required this.kunyomi,
    required this.onyomi,
  });

  final String kanji;
  final String meaning;
  final String level;
  final int strokeCount;
  final List<String> kunyomi;
  final List<String> onyomi;
}

class KanjiWritingPracticeScreen extends StatelessWidget {
  const KanjiWritingPracticeScreen({
    super.key,
    required this.data,
  });

  final KanjiWritingPracticeData data;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF4EFE8),
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(10, 4, 10, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Text(
                  'Kanji practice',
                  style: theme.textTheme.headlineMedium?.copyWith(
                    color: const Color(0xFFD2143A),
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.8,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              _HeaderCard(data: data),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: _ReadingChip(
                      title: 'KUNYOMI',
                      values: data.kunyomi,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _ReadingChip(
                      title: 'ONYOMI',
                      values: data.onyomi,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: Row(
                  children: [
                    Text(
                      'WRITING CANVAS',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: const Color(0xFF56565A),
                        fontWeight: FontWeight.w900,
                        letterSpacing: 0.4,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      'CLEAR CANVAS',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: const Color(0xFFD2143A),
                        fontWeight: FontWeight.w900,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              _WritingCanvas(kanji: data.kanji),
              const SizedBox(height: 8),
              _StrokeGuide(
                strokeCount: data.strokeCount,
                kanji: data.kanji,
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                height: 46,
                decoration: BoxDecoration(
                  color: const Color(0xFFD80F35),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Center(
                  child: Text(
                    'Check Accuracy',
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: _BottomGhostButton(label: 'SKIP KANJI'),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _BottomGhostButton(
                      label: 'ADD TO DECK',
                      highlighted: true,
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
}

class _HeaderCard extends StatelessWidget {
  const _HeaderCard({required this.data});

  final KanjiWritingPracticeData data;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(12, 14, 12, 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: const [
          BoxShadow(
            color: Color(0x10000000),
            blurRadius: 14,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(
                Icons.chevron_left_rounded,
                color: Color(0xFFC3BBB6),
                size: 24,
              ),
              Expanded(
                child: Center(
                  child: Text(
                    data.kanji,
                    style: const TextStyle(
                      color: Color(0xFF221C1E),
                      fontSize: 56,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              const Icon(
                Icons.chevron_right_rounded,
                color: Color(0xFFC3BBB6),
                size: 24,
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            data.meaning,
            style: theme.textTheme.headlineSmall?.copyWith(
              color: const Color(0xFF1F1E23),
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xFFF7F2EF),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  data.level,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: const Color(0xFF746E72),
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Container(
                width: 18,
                height: 18,
                decoration: const BoxDecoration(
                  color: Color(0xFFE4DEFF),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.volume_up_rounded,
                  size: 12,
                  color: Color(0xFF8170C6),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ReadingChip extends StatelessWidget {
  const _ReadingChip({
    required this.title,
    required this.values,
  });

  final String title;
  final List<String> values;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.fromLTRB(10, 10, 10, 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        children: [
          Text(
            title,
            style: theme.textTheme.labelSmall?.copyWith(
              color: const Color(0xFF8B8A92),
              fontWeight: FontWeight.w900,
              letterSpacing: 0.4,
            ),
          ),
          const SizedBox(height: 8),
          for (final value in values)
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text(
                value,
                textAlign: TextAlign.center,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: const Color(0xFFD2143A),
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _WritingCanvas extends StatelessWidget {
  const _WritingCanvas({required this.kanji});

  final String kanji;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: const Color(0xFFE2E0DE)),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: _CanvasGuidePainter(),
            ),
          ),
          Center(
            child: Text(
              kanji,
              style: const TextStyle(
                fontSize: 84,
                color: Color(0x18A9A9B0),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CanvasGuidePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFE5E0DB)
      ..strokeWidth = 1;

    canvas.drawLine(
      Offset(size.width / 2, 0),
      Offset(size.width / 2, size.height),
      paint,
    );
    canvas.drawLine(
      Offset(0, size.height / 2),
      Offset(size.width, size.height / 2),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _StrokeGuide extends StatelessWidget {
  const _StrokeGuide({
    required this.strokeCount,
    required this.kanji,
  });

  final int strokeCount;
  final String kanji;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(
                Icons.draw_rounded,
                size: 16,
                color: Color(0xFFD2143A),
              ),
              const SizedBox(width: 6),
              Text(
                'STROKE ORDER GUIDE ($strokeCount STROKES)',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: const Color(0xFF414047),
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const _GuideStep(label: '1'),
              const SizedBox(width: 8),
              const _GuideStep(label: '2'),
              const SizedBox(width: 8),
              _GuideStep(
                label: kanji,
                active: true,
              ),
              const SizedBox(width: 8),
              const _GuideStep(label: '...'),
            ],
          ),
        ],
      ),
    );
  }
}

class _GuideStep extends StatelessWidget {
  const _GuideStep({
    required this.label,
    this.active = false,
  });

  final String label;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: active ? const Color(0xFFD2143A) : const Color(0xFFE3DFDB),
        ),
      ),
      child: Center(
        child: Text(
          label,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: active
                    ? const Color(0xFFD2143A)
                    : const Color(0xFF8B8A92),
                fontWeight: FontWeight.w800,
              ),
        ),
      ),
    );
  }
}

class _BottomGhostButton extends StatelessWidget {
  const _BottomGhostButton({
    required this.label,
    this.highlighted = false,
  });

  final String label;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 28,
      decoration: BoxDecoration(
        color: highlighted
            ? const Color(0xFFE7E0FF)
            : const Color(0xFFF0ECE8),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Center(
        child: Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: highlighted
                    ? const Color(0xFF8E82D2)
                    : const Color(0xFF7E7771),
                fontWeight: FontWeight.w800,
              ),
        ),
      ),
    );
  }
}
