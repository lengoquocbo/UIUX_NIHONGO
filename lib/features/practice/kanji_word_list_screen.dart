import 'package:flutter/material.dart';

import 'kanji_flashcard_screen.dart';
import 'kanji_writing_practice_screen.dart';
import 'widgets/kanji_selectable_tile.dart';

class KanjiWordEntry {
  const KanjiWordEntry({
    required this.label,
    this.practice,
    this.flashcard,
  });

  final String label;
  final KanjiWritingPracticeData? practice;
  final KanjiFlashcardData? flashcard;
}

class KanjiWordListScreen extends StatefulWidget {
  const KanjiWordListScreen({
    super.key,
    required this.title,
    required this.items,
  });

  final String title;
  final List<KanjiWordEntry> items;

  @override
  State<KanjiWordListScreen> createState() => _KanjiWordListScreenState();
}

class _KanjiWordListScreenState extends State<KanjiWordListScreen> {
  final Set<int> _selectedIndexes = <int>{};
  bool _selectionMode = false;

  void _toggleSelectionMode() {
    setState(() {
      if (_selectionMode) {
        _selectionMode = false;
        _selectedIndexes.clear();
      } else {
        _selectionMode = true;
      }
    });
  }

  void _handleItemTap(int index) {
    if (_selectionMode) {
      setState(() {
        if (_selectedIndexes.contains(index)) {
          _selectedIndexes.remove(index);
        } else {
          _selectedIndexes.add(index);
        }
      });
      return;
    }

    final practice = widget.items[index].practice;
    if (practice != null) {
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => KanjiWritingPracticeScreen(data: practice),
        ),
      );
    }
  }

  void _createFlashcards() {
    final cards = _selectedIndexes
        .map((index) => widget.items[index].flashcard)
        .whereType<KanjiFlashcardData>()
        .toList();

    if (cards.isEmpty) {
      return;
    }

    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => KanjiFlashcardScreen(
          title: widget.title,
          cards: cards,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hasSelection = _selectedIndexes.isNotEmpty;

    return Scaffold(
      backgroundColor: const Color(0xFFF4EFE8),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 4, 12, 8),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.title,
                      style: theme.textTheme.headlineMedium?.copyWith(
                        color: const Color(0xFFD2143A),
                        fontWeight: FontWeight.w900,
                        letterSpacing: -0.8,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              height: 1,
              color: const Color(0xFFE2DAD2),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 10, 8, 10),
              child: Row(
                children: [
                  TextButton(
                    onPressed: _toggleSelectionMode,
                    style: TextButton.styleFrom(
                      foregroundColor: const Color(0xFF292929),
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: Text(
                      _selectionMode ? 'DESELECT' : 'SELECT',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: const Color(0xFF292929),
                        fontWeight: FontWeight.w900,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                  const Spacer(),
                  _FlashcardButton(
                    enabled: hasSelection,
                    onTap: hasSelection ? _createFlashcards : null,
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(8, 0, 8, 16),
                itemCount: widget.items.length,
                separatorBuilder: (_, __) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final isSelected = _selectedIndexes.contains(index);

                  return KanjiSelectableTile(
                    label: widget.items[index].label,
                    selectionMode: _selectionMode,
                    isSelected: isSelected,
                    onTap: () => _handleItemTap(index),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FlashcardButton extends StatelessWidget {
  const _FlashcardButton({
    required this.enabled,
    required this.onTap,
  });

  final bool enabled;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: enabled ? onTap : null,
        borderRadius: BorderRadius.circular(999),
        child: Container(
          height: 28,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: enabled
                ? const Color(0xFFD2143A)
                : const Color(0xFFD69AA8),
            borderRadius: BorderRadius.circular(999),
          ),
          child: Center(
            child: Text(
              'CREATE FLASHCARD',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0.3,
                  ),
            ),
          ),
        ),
      ),
    );
  }
}
