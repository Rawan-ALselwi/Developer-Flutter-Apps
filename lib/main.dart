// lib/main.dart
import 'pages/help_page.dart';
import 'package:flutter/material.dart';
import 'helpers/storage.dart';
import 'pages/splash.dart';
import 'pages/login.dart';
import 'pages/signup.dart';
import 'pages/main_shell.dart';
import 'pages/about_page.dart';
import 'pages/settings.dart';
import 'pages/profile.dart';
import 'pages/schedules.dart';
import 'pages/home.dart';
import 'pages/search.dart';
import 'pages/postponed_page.dart';
import 'pages/finished_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final dark = await Storage.getDarkMode();
  runApp(MyApp(initialDark: dark));
}

class MyApp extends StatefulWidget {
  final bool initialDark;
  const MyApp({Key? key, required this.initialDark}) : super(key: key);
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool darkMode = false;
  final MaterialColor primaryBlue = Colors.indigo;
  final Color accentDarkGreen = const Color(0xFF00695C);

  @override
  void initState() {
    super.initState();
    darkMode = widget.initialDark;
  }

  void toggleTheme(bool v) {
    setState(() => darkMode = v);
    Storage.setDarkMode(v);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'مواعيد الجامعة',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: darkMode ? Brightness.dark : Brightness.light,
        primarySwatch: primaryBlue,
        scaffoldBackgroundColor: darkMode ? Colors.grey[900] : Colors.grey[50],
        appBarTheme: AppBarTheme(backgroundColor: darkMode ? primaryBlue.shade700 : primaryBlue.shade800),
        floatingActionButtonTheme: FloatingActionButtonThemeData(backgroundColor: accentDarkGreen),
        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: Colors.grey[300],
          selectedItemColor: primaryBlue.shade800,
          unselectedItemColor: Colors.grey[700],
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (_) => const SplashPage(),
        '/login': (_) => const LoginPage(),
        '/signup': (_) => const SignUpPage(),
        '/main': (_) => MainShell(onToggleTheme: toggleTheme, darkMode: darkMode),
        '/settings': (_) => SettingsPage(onToggleTheme: toggleTheme, darkMode: darkMode),
        '/profile': (_) => const ProfilePage(),
        '/about': (_) => const AboutPage(),
        '/schedules_manager': (_) => const SchedulesManagerPage(),
        '/home': (_) => const HomePage(),
        '/search': (_) => const SearchPage(),
        '/postponed': (_) => const PostponedPage(),
        '/finished': (_) => const FinishedPage(),
        '/help': (_) => const HelpPage(),
      },
    );
  }
}
