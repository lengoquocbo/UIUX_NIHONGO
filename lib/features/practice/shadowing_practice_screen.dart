import 'package:flutter/material.dart';

import 'shadowing_session_models.dart';
import 'shadowing_topic_intro_screen.dart';

class ShadowingPracticeScreen extends StatelessWidget {
  const ShadowingPracticeScreen({super.key});

  static const _levelChips = ['All', 'N5', 'N4', 'N3', 'N2', 'N1'];

  static const _dailyConversationItems = [
    _ShadowingPracticeItem(
      badge: 'N5 BASIC',
      title: 'Morning Greeting',
      subtitle: '5m   Low Intensity',
      leadingIcon: Icons.chat_bubble_outline_rounded,
      leadingBackgroundColor: Color(0xFFFDE7EE),
    ),
    _ShadowingPracticeItem(
      badge: 'N4 PRE-INT',
      title: 'At the Ramen Shop',
      subtitle: '8m   Medium',
      leadingIcon: Icons.restaurant_outlined,
      leadingBackgroundColor: Color(0xFFFFE7EC),
    ),
  ];

  static const _businessItems = [
    _ShadowingPracticeItem(
      badge: 'N2 ADVANCED',
      title: 'Meeting Keynote & Summarizing',
      subtitle:
          'Master keigo and formal sentence structures for high-stakes office environments.',
      footer: '15 MIN   HIGH INTENSITY',
      highlightLeftBorder: true,
      showPrimaryAction: true,
      trailingIcon: Icons.star_rounded,
    ),
    _ShadowingPracticeItem(
      badge: 'N1 BUSINESS',
      title: 'Polite Email Follow-ups',
      subtitle: '10 MIN   MEDIUM',
      trailingIcon: Icons.star_border_rounded,
      showMutedAction: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF6F3EE),
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(14, 12, 14, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 46,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.search_rounded,
                      color: Color(0xFFB1B5BE),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      'Search topics...',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: const Color(0xFFB1B5BE),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: List.generate(_levelChips.length, (index) {
                  final isSelected = index == 0;
                  return Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: isSelected ? const Color(0xFFD3143A) : Colors.white,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      _levelChips[index].toUpperCase(),
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: isSelected
                            ? Colors.white
                            : const Color(0xFF9EA4B0),
                        fontWeight: FontWeight.w900,
                        letterSpacing: 0.3,
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 18),
              Text(
                'FEATURED PRACTICE',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: const Color(0xFF949AA6),
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.9,
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 170,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _FeaturedPracticeCard(
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const ShadowingTopicIntroScreen(
                              topic: dailySmallTalkTopic,
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(width: 14),
                    _FeaturedPracticeSideCard(),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              _SectionHeader(title: 'Daily Conversation'),
              const SizedBox(height: 12),
              for (final item in _dailyConversationItems) ...[
                _ShadowingTile(item: item),
                const SizedBox(height: 12),
              ],
              const SizedBox(height: 8),
              _SectionHeader(title: 'Business'),
              const SizedBox(height: 12),
              for (final item in _businessItems) ...[
                _ShadowingTile(item: item),
                const SizedBox(height: 12),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: const Color(0xFF23252E),
                fontWeight: FontWeight.w900,
              ),
        ),
        const Spacer(),
        Text(
          'View all',
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: const Color(0xFFD3143A),
                fontWeight: FontWeight.w800,
              ),
        ),
      ],
    );
  }
}

class _FeaturedPracticeCard extends StatelessWidget {
  const _FeaturedPracticeCard({this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(28),
        child: Container(
          width: 304,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            gradient: const LinearGradient(
              colors: [Color(0xFF88A4D7), Color(0xFF35548F)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: Container(
                  height: 86,
                  decoration: const BoxDecoration(
                    borderRadius:
                        BorderRadius.vertical(bottom: Radius.circular(28)),
                    gradient: LinearGradient(
                      colors: [Color(0x00000000), Color(0xC0000000)],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 14,
                top: 18,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFE3EA),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'BEGINNER',
                    style: TextStyle(
                      color: Color(0xFFCA3355),
                      fontSize: 9,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ),
              const Positioned(
                right: 22,
                top: 20,
                child: Icon(
                  Icons.landscape_rounded,
                  color: Colors.white70,
                  size: 42,
                ),
              ),
              Positioned(
                left: 18,
                right: 18,
                bottom: 18,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Daily Small Talk',
                      style:
                          Theme.of(context).textTheme.headlineSmall?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w900,
                              ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Build confidence with casual conversations like greetings, weather talk, and daily life topics.',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: const Color(0xFFE3E8F4),
                            height: 1.35,
                            fontWeight: FontWeight.w500,
                          ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        const Icon(Icons.timelapse_rounded,
                            size: 14, color: Colors.white70),
                        const SizedBox(width: 4),
                        Text(
                          '12 MIN',
                          style:
                              Theme.of(context).textTheme.labelSmall?.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w800,
                                  ),
                        ),
                        const SizedBox(width: 16),
                        const Icon(Icons.whatshot_outlined,
                            size: 14, color: Colors.white70),
                        const SizedBox(width: 4),
                        Text(
                          '670 PRACTICED',
                          style:
                              Theme.of(context).textTheme.labelSmall?.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w800,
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
      ),
    );
  }
}

class _FeaturedPracticeSideCard extends StatelessWidget {
  const _FeaturedPracticeSideCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 84,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          colors: [Color(0xFFF1C3A9), Color(0xFF8C5A3B)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: const Center(
        child: Icon(
          Icons.record_voice_over_rounded,
          color: Colors.white,
          size: 34,
        ),
      ),
    );
  }
}

class _ShadowingPracticeItem {
  const _ShadowingPracticeItem({
    required this.badge,
    required this.title,
    required this.subtitle,
    this.footer,
    this.leadingIcon,
    this.leadingBackgroundColor,
    this.highlightLeftBorder = false,
    this.showPrimaryAction = false,
    this.showMutedAction = false,
    this.trailingIcon,
  });

  final String badge;
  final String title;
  final String subtitle;
  final String? footer;
  final IconData? leadingIcon;
  final Color? leadingBackgroundColor;
  final bool highlightLeftBorder;
  final bool showPrimaryAction;
  final bool showMutedAction;
  final IconData? trailingIcon;
}

class _ShadowingTile extends StatelessWidget {
  const _ShadowingTile({required this.item});

  final _ShadowingPracticeItem item;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: item.highlightLeftBorder
            ? const Border(
                left: BorderSide(
                  color: Color(0xFFD3143A),
                  width: 4,
                ),
              )
            : null,
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 14,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (item.leadingIcon != null) ...[
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: item.leadingBackgroundColor ?? const Color(0xFFF5F5F5),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                item.leadingIcon,
                color: const Color(0xFF69707F),
                size: 24,
              ),
            ),
            const SizedBox(width: 14),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF7F2F3),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    item.badge,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: const Color(0xFFB56B7B),
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        item.title,
                        style: theme.textTheme.titleLarge?.copyWith(
                          color: const Color(0xFF21242E),
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                    if (item.trailingIcon != null)
                      Icon(
                        item.trailingIcon,
                        color: const Color(0xFFD3143A),
                        size: 18,
                      ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  item.subtitle,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: const Color(0xFF7D8491),
                    height: 1.35,
                  ),
                ),
                if (item.footer != null) ...[
                  const SizedBox(height: 10),
                  Text(
                    item.footer!,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: const Color(0xFFA2A8B4),
                      fontWeight: FontWeight.w900,
                      letterSpacing: 0.4,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 12),
          if (item.showPrimaryAction)
            const _ActionCircle(
              icon: Icons.play_arrow_rounded,
              backgroundColor: Color(0xFF23252E),
              iconColor: Colors.white,
            )
          else if (item.showMutedAction)
            const _ActionCircle(
              icon: Icons.play_arrow_rounded,
              backgroundColor: Color(0xFFF0F1F4),
              iconColor: Color(0xFF767D8B),
            )
          else
            const Icon(
              Icons.chevron_right_rounded,
              color: Color(0xFFC7CBD4),
              size: 20,
            ),
        ],
      ),
    );
  }
}

class _ActionCircle extends StatelessWidget {
  const _ActionCircle({
    required this.icon,
    required this.backgroundColor,
    required this.iconColor,
  });

  final IconData icon;
  final Color backgroundColor;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: backgroundColor,
        shape: BoxShape.circle,
      ),
      child: Icon(
        icon,
        color: iconColor,
        size: 20,
      ),
    );
  }
}
