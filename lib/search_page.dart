import 'package:flutter/material.dart';


class SearchPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFE6EB),
      appBar: AppBar(
        backgroundColor: Color(0xFFE14F6B),
        title: Text("صفحة البحث"),
        centerTitle: true,
      ),
      body: Center(
        child: Text(
          "هنا صفحة البحث",
          style: TextStyle(fontSize: 24, color: Color(0xFF8B1E3F)),
        ),
      ),
    );
  }
}