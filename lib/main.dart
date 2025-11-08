import 'package:flutter/material.dart';

void main() {
  runApp(const ElegantCV());
}

class ElegantCV extends StatelessWidget {
  const ElegantCV({super.key});

  @override
  Widget build(BuildContext context) {
    const mainColor = Color(0xFF6A5ACD); // بنفسجي مائل للأزرق

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text("CV"),
          backgroundColor: mainColor,
        ),
        backgroundColor: Colors.grey[300],
        body: SingleChildScrollView(
          child: Center(
            child: Container(
              width: double.infinity,
              margin: const EdgeInsets.all(20),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.blueGrey[100],
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // الصورة الشخصية
                  CircleAvatar(
                    radius: 45,
                    backgroundImage: Image.asset('images/image1.jpg').image,
                  ),
                  const SizedBox(height: 10),

                  // الاسم والمسمى
                  const Text(
                    "RAWAN AL_SELWI",
                    style: TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black),
                  ),
                  const Text(
                    "Developer",
                    style: TextStyle(fontSize: 16, color: Colors.black54),
                  ),

                  // خط تحت كلمة Developer
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 5),
                    height: 2,
                    width: 100,
                    color: mainColor,
                  ),

                  const SizedBox(height: 20),

                  // المعلومات الشخصية
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text("Email:",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16)),
                      Text("alselwirawan@gmail.com", style: TextStyle(fontSize: 16)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text("Phone:",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16)),
                      Text("776689522", style: TextStyle(fontSize: 16)),
                    ],
                  ),

                  const SizedBox(height: 15),
                  Divider(color: mainColor, thickness: 1.5),
                  const SizedBox(height: 15),

                  // قسم المهارات
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Skills",
                      style: TextStyle(
                          fontSize: 18,
                          color: mainColor,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Align(
                      alignment: Alignment.centerLeft,
                      child: Text("- Flutter Development")),
                  const Align(
                      alignment: Alignment.centerLeft,
                      child: Text("- UI/UX Design")),
                  const Align(
                      alignment: Alignment.centerLeft,
                      child: Text("- Git & GitHub")),

                  const SizedBox(height: 15),
                  Divider(color: mainColor, thickness: 1.5),
                  const SizedBox(height: 15),

                  // قسم التعليم
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Educational level",
                      style: TextStyle(
                          fontSize: 18,
                          color: mainColor,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Align(
                      alignment: Alignment.centerLeft,
                      child: Text("- Bachelor's degree in Information Technology")),
                  const Align(
                      alignment: Alignment.centerLeft,
                      child: Text("- Master of Mobile Application Development")),

                  const SizedBox(height: 15),
                  Divider(color: mainColor, thickness: 1.5),
                  const SizedBox(height: 15),

                  // قسم الخبرة
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Experiences",
                      style: TextStyle(
                          fontSize: 18,
                          color: mainColor,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Align(
                      alignment: Alignment.centerLeft,
                      child: Text("- Flutter developer at YemenSoft")),
                  const Align(
                      alignment: Alignment.centerLeft,
                      child: Text("- Training at a graduate studies institute")),

                  const SizedBox(height: 15),
                  Divider(color: mainColor, thickness: 1.5),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
