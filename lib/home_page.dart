import 'package:flutter/material.dart';


class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFE6EB),
      appBar: AppBar(
        backgroundColor: Color(0xFF8B1E58),
        title: Text("الصفحة الرئيسية"),
        centerTitle: true,
      ),
      body: Center(
        child: Text(
          "مرحباً بك في الصفحة الرئيسية",
          style: TextStyle(fontSize: 24, color: Color(0xFFEF254F)),
        ),
      ),
    );
  }
}