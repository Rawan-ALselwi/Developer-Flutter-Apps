import 'package:flutter/material.dart';


class AccountPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFE6EB),
      appBar: AppBar(
        backgroundColor: Color(0xFFE14F6B),
        title: Text("صفحة الحساب"),
        centerTitle: true,
      ),
      body: Center(
        child: Text(
          "معلومات الحساب",
          style: TextStyle(fontSize: 24, color: Color(0xFF8B1E3F)),
        ),
      ),
    );
  }
}