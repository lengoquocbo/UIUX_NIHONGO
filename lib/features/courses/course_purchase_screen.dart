import 'package:flutter/material.dart';

import 'course_payment_flow_screen.dart';

class CoursePurchaseScreen extends StatelessWidget {
  const CoursePurchaseScreen({
    super.key,
    required this.title,
    required this.price,
    this.badge = 'BESTSELLER',
  });

  final String title;
  final String price;
  final String badge;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF7F5F2),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 10, 8, 8),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.arrow_back_ios_new_rounded),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.more_vert_rounded),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF9D36D),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        badge,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: const Color(0xFF32210A),
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                title,
                                style: theme.textTheme.headlineMedium?.copyWith(
                                  color: const Color(0xFF20242E),
                                  fontWeight: FontWeight.w900,
                                  height: 0.95,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                price,
                                style: theme.textTheme.headlineMedium?.copyWith(
                                  color: const Color(0xFF12141A),
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  const Icon(Icons.people_alt_outlined,
                                      size: 16, color: Color(0xFF7D8592)),
                                  const SizedBox(width: 4),
                                  Text(
                                    '18k',
                                    style:
                                        theme.textTheme.bodyMedium?.copyWith(
                                      color: const Color(0xFF7D8592),
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  const Icon(Icons.star_rounded,
                                      size: 16, color: Color(0xFFF3C835)),
                                  const SizedBox(width: 4),
                                  Text(
                                    '4.8',
                                    style:
                                        theme.textTheme.bodyMedium?.copyWith(
                                      color: const Color(0xFF7D8592),
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const _PurchaseMascot(),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(32),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Course Content Preview',
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: const Color(0xFF23262E),
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'You can',
                            style: theme.textTheme.headlineSmall?.copyWith(
                              color: const Color(0xFF20242E),
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          const SizedBox(height: 14),
                          for (final item in const [
                            'Use this for any personal project or client purpose.',
                            'Use this for any personal project or client purpose.',
                            'Use this for any personal project or client purpose.',
                            'Use this for any personal project or client purpose.',
                          ]) ...[
                            _PurchaseBullet(text: item),
                            const SizedBox(height: 10),
                          ],
                          const SizedBox(height: 4),
                          Text(
                            'Trial lesson',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: const Color(0xFF7B79FF),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 18),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
              ),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFEFF3),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(
                      Icons.lock_outline_rounded,
                      color: Color(0xFFD3143A),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: SizedBox(
                      height: 48,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => CoursePaymentFlowScreen(
                                courseTitle: title,
                                price: price,
                              ),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFD3143A),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(999),
                          ),
                        ),
                        child: const Text(
                          'Buy Now',
                          style: TextStyle(fontWeight: FontWeight.w800),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PurchaseBullet extends StatelessWidget {
  const _PurchaseBullet({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(top: 2),
          child: Icon(
            Icons.check_circle_rounded,
            color: Color(0xFF20242E),
            size: 18,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFF6F7683),
                  height: 1.4,
                ),
          ),
        ),
      ],
    );
  }
}

class _PurchaseMascot extends StatelessWidget {
  const _PurchaseMascot();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 92,
      height: 92,
      decoration: BoxDecoration(
        color: const Color(0xFFFFE8EC),
        borderRadius: BorderRadius.circular(28),
      ),
      child: const Icon(
        Icons.school_rounded,
        color: Color(0xFFB05447),
        size: 46,
      ),
    );
  }
}
