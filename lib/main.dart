import 'package:flutter/material.dart';

import 'features/courses/courses_screen.dart';
import 'features/home/home_screen.dart';
import 'features/login/login_screen.dart';
import 'features/practice/practice_screen.dart';
import 'features/profile/profile_screen.dart';
import 'features/register/register_screen.dart';
import 'features/splash/challenge_intro_screen.dart';
import 'features/tests/tests_screen.dart';
import 'shared/widgets/app_bottom_nav_bar.dart';

void main() {
  runApp(const TokyoNihongoApp());
}

class TokyoNihongoApp extends StatelessWidget {
  const TokyoNihongoApp({super.key});

  @override
  Widget build(BuildContext context) {
    const scaffoldColor = Color(0xFFF6F1E8);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tokyo Nihongo',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: scaffoldColor,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFD61F45),
          brightness: Brightness.light,
        ),
      ),
      home: const AppEntry(),
    );
  }
}

enum _AppStage { intro, login, register, authed }

class AppEntry extends StatefulWidget {
  const AppEntry({super.key});

  @override
  State<AppEntry> createState() => _AppEntryState();
}

class _AppEntryState extends State<AppEntry> {
  static const _mockEmail = 'quocbo303@gmail.com';
  static const _mockPassword = '123456789';

  _AppStage _stage = _AppStage.intro;
  String _displayName = 'Bo';

  @override
  Widget build(BuildContext context) {
    switch (_stage) {
      case _AppStage.intro:
        return ChallengeIntroScreen(
          onStart: () {
            setState(() {
              _stage = _AppStage.login;
            });
          },
        );
      case _AppStage.login:
        return LoginScreen(
          onCreateAccount: () {
            setState(() {
              _stage = _AppStage.register;
            });
          },
          onLogin: (email, password) async {
            final ok = email == _mockEmail && password == _mockPassword;
            if (ok) {
              setState(() {
                _displayName = 'Bo';
                _stage = _AppStage.authed;
              });
            }
            return ok;
          },
        );
      case _AppStage.register:
        return RegisterScreen(
          onBackToLogin: () {
            setState(() {
              _stage = _AppStage.login;
            });
          },
        );
      case _AppStage.authed:
        return AppShell(
          displayName: _displayName,
          onLogout: () {
            setState(() {
              _stage = _AppStage.login;
            });
          },
        );
    }
  }
}

class AppShell extends StatefulWidget {
  const AppShell({
    super.key,
    required this.displayName,
    required this.onLogout,
  });

  final String displayName;
  final VoidCallback onLogout;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final screens = <Widget>[
      HomeScreen(displayName: widget.displayName),
      const CoursesScreen(),
      const PracticeScreen(),
      const TestsScreen(),
      ProfileScreen(onLogout: widget.onLogout),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: screens,
      ),
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}
