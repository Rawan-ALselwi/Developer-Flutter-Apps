// lib/pages/main_shell.dart
import 'package:flutter/material.dart';
import 'home.dart';
import 'search.dart';
import 'postponed_page.dart';
import 'finished_page.dart';
import '../widgets/app_drawer.dart';

class MainShell extends StatefulWidget {
  final void Function(bool)? onToggleTheme;
  final bool darkMode;
  const MainShell({Key? key, this.onToggleTheme, this.darkMode = false}) : super(key: key);
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;
  @override
  Widget build(BuildContext context) {
    final pages = [
      const HomePage(),
      const SearchPage(),
      const PostponedPage(),
      const FinishedPage(),
    ];

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('مواعيد الجامعة'),
          backgroundColor: Colors.indigo,
          actions: [
            PopupMenuButton<String>(
              onSelected: (v) {
                if (v == 'help') Navigator.pushNamed(context, '/help');

                if (v == 'settings') Navigator.pushNamed(context, '/settings');
              },
              itemBuilder: (_) => [
                PopupMenuItem(value: 'help', child: Text('المساعدة')),
                const PopupMenuItem(value: 'settings', child: Text('الإعدادات')),
              ],
            ),
          ],
        ),
        drawer: const AppDrawer(),
        body: pages[_index],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _index,
          onTap: (i) => setState(() => _index = i),
          backgroundColor: Colors.grey[300],
          selectedItemColor: Colors.indigo,
          unselectedItemColor: Colors.grey[700],
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'الرئيسية'),
            BottomNavigationBarItem(icon: Icon(Icons.search), label: 'بحث'),
            BottomNavigationBarItem(icon: Icon(Icons.schedule), label: 'المؤجّلة'),
            BottomNavigationBarItem(icon: Icon(Icons.check_circle), label: 'المنتهية'),
          ],
        ),
      ),
    );
  }
}
