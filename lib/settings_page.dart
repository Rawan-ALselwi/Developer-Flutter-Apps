import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("الإعدادات"),
        backgroundColor: Color(0xFF26A69A),
      ),
      body: Center(
        child: Text(
          "صفحة الإعدادات",
          style: TextStyle(fontSize: 24, color: Color(0xFF26A69A)),
        ),
      ),
    );
  }
}
