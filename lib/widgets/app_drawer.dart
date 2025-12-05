// lib/widgets/app_drawer.dart
import 'package:flutter/material.dart';
import '../helpers/storage.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Drawer(
        child: Column(children: [
          DrawerHeader(
            decoration: const BoxDecoration(color: Colors.indigo),
            child: Align(
              alignment: Alignment.bottomRight,
              child: Text('القائمة', style: TextStyle(color: Colors.blue[100], fontSize: 28, fontWeight: FontWeight.bold)),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('الإعدادات'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/settings');
            },
          ),
          ListTile(
            leading: const Icon(Icons.info),
            title: const Text('عن التطبيق'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/about');
            },
          ),
          const Spacer(),
          ListTile(
            leading: const Icon(Icons.exit_to_app,color: Colors.redAccent,),
            title: const Text('تسجيل الخروج'),
            onTap: () async {
              await Storage.setLoggedIn(false);
              Navigator.pushReplacementNamed(context, '/login');
            },
          ),
        ]),
      ),
    );
  }
}
