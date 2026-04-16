import 'package:flutter/material.dart';

class KanjiFlashcardData {
  const KanjiFlashcardData({
    required this.kanji,
    required this.reading,
    required this.level,
    required this.meaning,
    this.mnemonic,
    this.example,
  });

  final String kanji;
  final String reading;
  final String level;
  final String meaning;
  final String? mnemonic;
  final String? example;
}

class KanjiFlashcardScreen extends StatefulWidget {
  const KanjiFlashcardScreen({
    super.key,
    required this.title,
    required this.cards,
  });

  final String title;
  final List<KanjiFlashcardData> cards;

  @override
  State<KanjiFlashcardScreen> createState() => _KanjiFlashcardScreenState();
}

class _KanjiFlashcardScreenState extends State<KanjiFlashcardScreen> {
  int _currentIndex = 0;
  bool _showBack = false;

  void _goPrevious() {
    if (_currentIndex == 0) return;
    setState(() {
      _currentIndex--;
      _showBack = false;
    });
  }

  void _goNext() {
    if (_currentIndex >= widget.cards.length - 1) return;
    setState(() {
      _currentIndex++;
      _showBack = false;
    });
  }

  void _flipCard() {
    setState(() {
      _showBack = !_showBack;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final card = widget.cards[_currentIndex];
    final progress = (_currentIndex + 1) / widget.cards.length;

    return Scaffold(
      backgroundColor: const Color(0xFFF4EFE8),
      body: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(10, 4, 10, 18),
          child: Column(
            children: [
              Row(
                children: [
                  Text(
                    widget.title,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      color: const Color(0xFFD2143A),
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.8,
                    ),
                  ),
                  const Spacer(),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'PROGRESS',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: const Color(0xFF77737A),
                          fontWeight: FontWeight.w900,
                          letterSpacing: 0.3,
                        ),
                      ),
                      Text(
                        '${_currentIndex + 1}/${widget.cards.length}',
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: const Color(0xFF222024),
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 2),
                      SizedBox(
                        width: 56,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(999),
                          child: LinearProgressIndicator(
                            value: progress,
                            minHeight: 4,
                            backgroundColor: const Color(0xFFE7E1DE),
                            valueColor: const AlwaysStoppedAnimation(
                              Color(0xFFD2143A),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Expanded(
                child: Column(
                  children: [
                    Expanded(
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: _flipCard,
                          borderRadius: BorderRadius.circular(28),
                          child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 260),
                            switchInCurve: Curves.easeOut,
                            switchOutCurve: Curves.easeIn,
                            transitionBuilder: (child, animation) {
                              final rotate = Tween<double>(
                                begin: 0.92,
                                end: 1,
                              ).animate(animation);

                              return ScaleTransition(
                                scale: rotate,
                                child: FadeTransition(
                                  opacity: animation,
                                  child: child,
                                ),
                              );
                            },
                            child: _showBack
                                ? _FlashcardBack(
                                    key: ValueKey('back-$_currentIndex'),
                                    card: card,
                                  )
                                : _FlashcardFront(
                                    key: ValueKey('front-$_currentIndex'),
                                    card: card,
                                  ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        _RoundNavButton(
                          icon: Icons.arrow_back_rounded,
                          onTap: _goPrevious,
                        ),
                        const Spacer(),
                        _RoundNavButton(
                          icon: Icons.arrow_forward_rounded,
                          onTap: _goNext,
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: const [
                        _ActionOption(
                          icon: Icons.replay_rounded,
                          label: 'AGAIN',
                          color: Color(0xFFE44647),
                        ),
                        _ActionOption(
                          icon: Icons.bolt_rounded,
                          label: 'HARD',
                          color: Color(0xFFF1A126),
                        ),
                        _ActionOption(
                          icon: Icons.check_rounded,
                          label: 'GOOD',
                          color: Color(0xFFD2143A),
                        ),
                        _ActionOption(
                          icon: Icons.rocket_launch_outlined,
                          label: 'EASY',
                          color: Color(0xFF6B7598),
                        ),
                      ],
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

class _FlashcardFront extends StatelessWidget {
  const _FlashcardFront({
    super.key,
    required this.card,
  });

  final KanjiFlashcardData card;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(18, 12, 18, 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: const [
          BoxShadow(
            color: Color(0x10000000),
            blurRadius: 16,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          const Align(
            alignment: Alignment.topRight,
            child: Icon(
              Icons.favorite_border_rounded,
              color: Color(0xFF2E2A2B),
              size: 20,
            ),
          ),
          const Spacer(),
          Text(
            card.kanji,
            style: const TextStyle(
              fontSize: 72,
              fontWeight: FontWeight.w600,
              color: Color(0xFF0F1C4E),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            card.reading,
            style: theme.textTheme.titleMedium?.copyWith(
              color: const Color(0xFF111A3E),
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 8,
              vertical: 3,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFF7F2EF),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              card.level,
              style: theme.textTheme.labelSmall?.copyWith(
                color: const Color(0xFF7C7574),
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            card.meaning,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: const Color(0xFF7D7684),
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Tap to flip',
            style: theme.textTheme.labelSmall?.copyWith(
              color: const Color(0xFFA4A0A5),
              fontWeight: FontWeight.w700,
            ),
          ),
          const Spacer(),
        ],
      ),
    );
  }
}

class _FlashcardBack extends StatelessWidget {
  const _FlashcardBack({
    super.key,
    required this.card,
  });

  final KanjiFlashcardData card;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
      decoration: BoxDecoration(
        color: const Color(0xFF101A43),
        borderRadius: BorderRadius.circular(28),
        boxShadow: const [
          BoxShadow(
            color: Color(0x19000000),
            blurRadius: 18,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0x26FFFFFF),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  card.level,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const Spacer(),
              const Icon(
                Icons.flip_rounded,
                color: Color(0x99FFFFFF),
                size: 18,
              ),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            card.kanji,
            style: const TextStyle(
              fontSize: 56,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            card.meaning,
            style: theme.textTheme.headlineSmall?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Reading: ${card.reading}',
            style: theme.textTheme.bodyLarge?.copyWith(
              color: const Color(0xFFD4D9EF),
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 18),
          _BackInfoBlock(
            title: 'Mnemonic',
            body: card.mnemonic ?? 'Visualize this kanji in a real-life scene to lock in the shape.',
          ),
          const SizedBox(height: 14),
          _BackInfoBlock(
            title: 'Example',
            body: card.example ?? 'Practice reading and recalling this kanji before moving on.',
          ),
          const Spacer(),
          Align(
            alignment: Alignment.center,
            child: Text(
              'Tap card to return',
              style: theme.textTheme.labelSmall?.copyWith(
                color: const Color(0x99FFFFFF),
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BackInfoBlock extends StatelessWidget {
  const _BackInfoBlock({
    required this.title,
    required this.body,
  });

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0x14FFFFFF),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: theme.textTheme.labelMedium?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.3,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            body,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: const Color(0xFFDCE1F2),
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}

class _RoundNavButton extends StatelessWidget {
  const _RoundNavButton({
    required this.icon,
    required this.onTap,
  });

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: Container(
          width: 34,
          height: 34,
          decoration: const BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            color: const Color(0xFF3A3738),
            size: 18,
          ),
        ),
      ),
    );
  }
}

class _ActionOption extends StatelessWidget {
  const _ActionOption({
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: color),
          ),
          child: Icon(icon, color: color, size: 16),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: const Color(0xFF736D70),
                fontWeight: FontWeight.w800,
              ),
        ),
      ],
    );
  }
}
