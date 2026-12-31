import 'package:material_ui/material_ui.dart';

import 'screens/calculator_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/guide_screen.dart';
import 'screens/history_screen.dart';
import 'screens/learn_tense_screen.dart';
import 'screens/login_screen.dart';
import 'theme/app_theme.dart';

class RainWaterApp extends StatefulWidget {
  const RainWaterApp({super.key});

  @override
  State<RainWaterApp> createState() => _RainWaterAppState();
}

class _RainWaterAppState extends State<RainWaterApp> {
  final ThemeMode _themeMode = ThemeMode.system;
  bool _isLoggedIn = false;
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      DashboardScreen(onCalculate: () => setState(() => _selectedIndex = 1)),
      const LearnTenseScreen(),
      const _MenuPlaceholderScreen(
        icon: Icons.edit_note_outlined,
        title: 'Practice',
        subtitle: 'Sharpen your skills with guided tense exercises.',
      ),
      const _MenuPlaceholderScreen(
        icon: Icons.quiz_outlined,
        title: 'Quiz',
        subtitle: 'Test your knowledge with interactive quizzes.',
      ),
      const _MenuPlaceholderScreen(
        icon: Icons.trending_up_outlined,
        title: 'Progress',
        subtitle: 'Track your learning streak, scores, and milestones.',
      ),
      const _MenuPlaceholderScreen(
        icon: Icons.person_outline,
        title: 'Profile',
        subtitle: 'Manage your account and preferences.',
      ),
    ];

    return MaterialApp(
      title: 'Tensiva',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: _isLoggedIn
          ? Scaffold(
              body: IndexedStack(index: _selectedIndex, children: destinations),
              bottomNavigationBar: BottomNavigationBar(
                type: BottomNavigationBarType.fixed,
                currentIndex: _selectedIndex,
                onTap: (index) => setState(() => _selectedIndex = index),
                items: const [
                  BottomNavigationBarItem(
                    icon: Icon(Icons.home_outlined),
                    activeIcon: Icon(Icons.home),
                    label: 'Home',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.menu_book_outlined),
                    activeIcon: Icon(Icons.menu_book),
                    label: 'Learn Tense',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.edit_note_outlined),
                    activeIcon: Icon(Icons.edit_note),
                    label: 'Practice',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.quiz_outlined),
                    activeIcon: Icon(Icons.quiz),
                    label: 'Quiz',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.trending_up_outlined),
                    activeIcon: Icon(Icons.trending_up),
                    label: 'Progress',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.person_outline),
                    activeIcon: Icon(Icons.person),
                    label: 'Profile',
                  ),
                ],
              ),
            )
          : LoginScreen(
              onLoginSuccess: () => setState(() => _isLoggedIn = true),
            ),
    );
  }
}

class _MenuPlaceholderScreen extends StatelessWidget {
  const _MenuPlaceholderScreen({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return SafeArea(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: colors.primaryContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 48, color: colors.onPrimaryContainer),
              ),
              const SizedBox(height: 16),
              Text(
                title,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
