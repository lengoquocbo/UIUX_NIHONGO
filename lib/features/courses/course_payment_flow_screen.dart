import 'package:flutter/material.dart';

enum _PaymentStep { method, pending, success }

class CoursePaymentFlowScreen extends StatefulWidget {
  const CoursePaymentFlowScreen({
    super.key,
    required this.courseTitle,
    required this.price,
  });

  final String courseTitle;
  final String price;

  @override
  State<CoursePaymentFlowScreen> createState() => _CoursePaymentFlowScreenState();
}

class _CoursePaymentFlowScreenState extends State<CoursePaymentFlowScreen> {
  _PaymentStep _step = _PaymentStep.method;
  int _selectedMethod = 0;

  static const _methods = [
    _PaymentMethod(
      title: 'Credit / Debit Card',
      subtitle: 'Visa, MasterCard, JCB',
      trailing: '•••• •••• •••• 4242',
      icon: Icons.credit_card_rounded,
      accent: Color(0xFFE95C69),
    ),
    _PaymentMethod(
      title: 'Digital Wallet',
      subtitle: 'Apple Pay / Google Pay',
      trailing: null,
      icon: Icons.account_balance_wallet_rounded,
      accent: Color(0xFF8C8C98),
    ),
    _PaymentMethod(
      title: 'MoMo E-Wallet',
      subtitle: 'Instant confirmation in Vietnam',
      trailing: null,
      icon: Icons.wallet_rounded,
      accent: Color(0xFFF15B92),
    ),
    _PaymentMethod(
      title: 'Bank Transfer',
      subtitle: 'Vietnamese local banks via Napas',
      trailing: null,
      icon: Icons.account_balance_rounded,
      accent: Color(0xFF96929A),
    ),
    _PaymentMethod(
      title: 'PayPal',
      subtitle: 'Fast, secure global checkout',
      trailing: null,
      icon: Icons.payments_rounded,
      accent: Color(0xFF7A8597),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F4F2),
      body: SafeArea(
        child: switch (_step) {
          _PaymentStep.method => _buildMethodStep(context),
          _PaymentStep.pending => _buildPendingStep(context),
          _PaymentStep.success => _buildSuccessStep(context),
        },
      ),
    );
  }

  Widget _buildMethodStep(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(8, 10, 8, 6),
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
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Course Payment',
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: const Color(0xFF202434),
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 16),
                for (var i = 0; i < _methods.length; i++) ...[
                  _PaymentMethodCard(
                    method: _methods[i],
                    isSelected: _selectedMethod == i,
                    onTap: () {
                      setState(() {
                        _selectedMethod = i;
                      });
                    },
                  ),
                  const SizedBox(height: 14),
                ],
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 8, 14, 18),
          child: SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: () {
                setState(() {
                  _step = _PaymentStep.pending;
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFD3143A),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(999),
                ),
                elevation: 0,
              ),
              child: Text(
                'Pay ${widget.price}',
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPendingStep(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 10, 8, 16),
      child: Column(
        children: [
          Row(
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
          const SizedBox(height: 10),
          Expanded(
            child: Center(
              child: Container(
                width: double.infinity,
                margin: const EdgeInsets.symmetric(horizontal: 10),
                padding: const EdgeInsets.fromLTRB(20, 22, 20, 28),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(34),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x18000000),
                      blurRadius: 24,
                      offset: Offset(0, 14),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Course Payment',
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: const Color(0xFF202434),
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Divider(color: Color(0xFFE3DCE1)),
                    const SizedBox(height: 12),
                    Text(
                      'Please wait for confirmation.',
                      style: theme.textTheme.headlineMedium?.copyWith(
                        color: const Color(0xFF4E4D77),
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '${widget.courseTitle} • ${widget.price}',
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: const Color(0xFF727688),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 22),
                    const Divider(color: Color(0xFFE3DCE1)),
                    const SizedBox(height: 18),
                    Center(
                      child: Container(
                        width: 156,
                        height: 156,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFEFF1),
                          borderRadius: BorderRadius.circular(28),
                        ),
                        child: const Icon(
                          Icons.pending_actions_rounded,
                          size: 72,
                          color: Color(0xFFB4604D),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Container(
            width: double.infinity,
            height: 50,
            margin: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              color: const Color(0xFFEA7A93),
              borderRadius: BorderRadius.circular(18),
            ),
            child: TextButton(
              onPressed: () {
                setState(() {
                  _step = _PaymentStep.success;
                });
              },
              child: const Text(
                '•  •  •',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSuccessStep(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 10, 8, 16),
      child: Column(
        children: [
          Row(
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
          const SizedBox(height: 10),
          Expanded(
            child: Center(
              child: Container(
                width: double.infinity,
                margin: const EdgeInsets.symmetric(horizontal: 10),
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(34),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x18000000),
                      blurRadius: 24,
                      offset: Offset(0, 14),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Course Payment',
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: const Color(0xFF202434),
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Divider(color: Color(0xFFE3DCE1)),
                    const SizedBox(height: 18),
                    Text(
                      'Congratulations',
                      style: theme.textTheme.headlineMedium?.copyWith(
                        color: const Color(0xFF4E4D77),
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Payment Successful!',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        color: const Color(0xFF5D5A61),
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Divider(color: Color(0xFFE3DCE1)),
                    const Spacer(),
                    Center(
                      child: Container(
                        width: 94,
                        height: 94,
                        decoration: const BoxDecoration(
                          color: Color(0xFFD3143A),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Color(0x30D3143A),
                              blurRadius: 24,
                              offset: Offset(0, 12),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.star_rounded,
                          color: Colors.white,
                          size: 40,
                        ),
                      ),
                    ),
                    const Spacer(),
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).popUntil((route) => route.isFirst);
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
                          'Start Learning',
                          style: TextStyle(fontWeight: FontWeight.w800),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.of(context).popUntil((route) => route.isFirst);
                        },
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFF23262E),
                          side: const BorderSide(color: Color(0xFF2D2D30)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(999),
                          ),
                        ),
                        child: const Text(
                          'Back to Home',
                          style: TextStyle(fontWeight: FontWeight.w800),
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
    );
  }
}

class _PaymentMethodCard extends StatelessWidget {
  const _PaymentMethodCard({
    required this.method,
    required this.isSelected,
    required this.onTap,
  });

  final _PaymentMethod method;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(26),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(26),
            border: Border.all(
              color: isSelected
                  ? const Color(0xFFD3143A)
                  : const Color(0xFFF0E6E7),
              width: isSelected ? 1.6 : 1,
            ),
            boxShadow: const [
              BoxShadow(
                color: Color(0x10000000),
                blurRadius: 18,
                offset: Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: method.accent.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(method.icon, color: method.accent),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            method.title,
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  color: const Color(0xFF22242C),
                                  fontWeight: FontWeight.w800,
                                ),
                          ),
                        ),
                        if (isSelected)
                          const Icon(
                            Icons.check_circle_rounded,
                            color: Color(0xFFD3143A),
                            size: 22,
                          )
                        else
                          const Icon(
                            Icons.chevron_right_rounded,
                            color: Color(0xFFBEADB0),
                          ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      method.subtitle,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: const Color(0xFF8A8D97),
                            height: 1.35,
                          ),
                    ),
                    if (method.trailing != null) ...[
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF5F3F4),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                method.trailing!,
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                      color: const Color(0xFF5A5B62),
                                      letterSpacing: 1.2,
                                      fontWeight: FontWeight.w700,
                                    ),
                              ),
                            ),
                            const Icon(
                              Icons.credit_card,
                              size: 18,
                              color: Color(0xFF7E8390),
                            ),
                          ],
                        ),
                      ),
                    ],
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

class _PaymentMethod {
  const _PaymentMethod({
    required this.title,
    required this.subtitle,
    required this.trailing,
    required this.icon,
    required this.accent,
  });

  final String title;
  final String subtitle;
  final String? trailing;
  final IconData icon;
  final Color accent;
}
