import 'package:flutter/material.dart';


class SettingsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFE6EB),
      appBar: AppBar(
        backgroundColor: Color(0xFF8B1E3F),
        title: Text("الإعدادات"),
        centerTitle: true,
      ),
      body: Center(
        child: Text(
          "إعدادات التطبيق",
          style: TextStyle(fontSize: 24, color: Color(0xFFE14F6B)),
        ),
      ),
    );
  }
}