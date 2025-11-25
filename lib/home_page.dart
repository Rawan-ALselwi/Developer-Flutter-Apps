import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController field1 = TextEditingController();
  TextEditingController field2 = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("الصفحة الرئيسية"),
        backgroundColor: Color(0xFF0288D1),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: field1,
              decoration: InputDecoration(
                labelText: "ادخل النص هنا",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(color: Color(0xFF0288D1)),
                ),
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: field2,
              decoration: InputDecoration(
                labelText: "حقل نسخ النص",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(color: Color(0xFFFF8A65)),
                ),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  field2.text = field1.text;
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF26A69A),
                padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15)),
              ),
              child: Text("نسخ النص", style: TextStyle(fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }
}
