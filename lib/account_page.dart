import 'package:flutter/material.dart';

class AccountPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(" الحساب الشخصي "),
        backgroundColor: Color(0xFFFF8A65),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [

            CircleAvatar(
              radius: 60,
              backgroundImage: Image.asset('images/image1.jpg').image,
            ),
            SizedBox(height: 20),

            // الاسم
            Text(
              "روان نبيل الصلوي",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFFFF8A65),
              ),
            ),
            SizedBox(height: 10),


            Card(
              color: Color(0xFFE1F5FE),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: ListTile(
                leading: Icon(Icons.email, color: Color(0xFF0288D1)),
                title: Text("rawanalselwi@gmail.com"),
              ),
            ),
            SizedBox(height: 10),

            // رقم الجوال
            Card(
              color: Color(0xFFE0F2F1),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: ListTile(
                leading: Icon(Icons.phone, color: Color(0xFF26A69A)),
                title: Text("712345678 967+"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
