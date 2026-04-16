import 'package:flutter/material.dart';

import 'widgets/profile_account_status_card.dart';
import 'widgets/profile_awards_card.dart';
import 'widgets/profile_cover_header.dart';
import 'widgets/profile_info_card.dart';
import 'widgets/profile_progress_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
    required this.onLogout,
  });

  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFF6F1E8), Color(0xFFF1E5E2), Color(0xFFF6F1E8)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(4, 6, 4, 28),
          child: Column(
            children: [
              const ProfileCoverHeader(),
              const SizedBox(height: 14),
              const ProfileInfoCard(),
              const SizedBox(height: 14),
              const ProfileProgressCard(),
              const SizedBox(height: 14),
              const ProfileAccountStatusCard(),
              const SizedBox(height: 14),
              const ProfileAwardsCard(),
              const SizedBox(height: 22),
              _ProfileLogoutButton(onLogout: onLogout),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileLogoutButton extends StatelessWidget {
  const _ProfileLogoutButton({
    required this.onLogout,
  });

  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onLogout,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          width: 122,
          height: 34,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xFFE5DEE0)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.logout_rounded,
                size: 16,
                color: Color(0xFF6B7A90),
              ),
              const SizedBox(width: 8),
              Text(
                'Log out',
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: const Color(0xFF6B7A90),
                      fontWeight: FontWeight.w700,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
