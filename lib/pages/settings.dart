// lib/pages/settings_page.dart
import 'package:flutter/material.dart';
import '../helpers/storage.dart';

class SettingsPage extends StatefulWidget {
  final void Function(bool)? onToggleTheme;
  final bool darkMode;
  const SettingsPage({Key? key, this.onToggleTheme, this.darkMode = false}) : super(key: key);
  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _dark = false;
  @override
  void initState() {
    super.initState();
    _dark = widget.darkMode;
  }

  void _toggle(bool v) {
    setState(() => _dark = v);
    widget.onToggleTheme?.call(v);
    Storage.setDarkMode(v);
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('الإعدادات'),
          backgroundColor: Colors.indigo,
        ),
        body: ListView(
          padding: const EdgeInsets.all(12),
          children: [
            SwitchListTile(title: const Text('الوضع الليلي'), value: _dark, onChanged: _toggle),
            ListTile(
              title: const Text(' معلومات الحساب'),
              trailing: const Icon(Icons.arrow_forward),
              onTap: () => Navigator.pushNamed(context, '/profile'),
            ),
            ListTile(
              title: const Text('عن التطبيق'),
              trailing: const Icon(Icons.arrow_forward),
              onTap: () => Navigator.pushNamed(context, '/about'),
            ),
          ],
        ),
      ),
    );
  }
}
