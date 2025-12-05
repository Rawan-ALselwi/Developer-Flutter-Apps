// lib/pages/about_page.dart
import 'package:flutter/material.dart';


class AboutPage extends StatelessWidget {
  const AboutPage({Key? key}) : super(key: key);


  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('عن التطبيق'),
          backgroundColor: Colors.indigo,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const SizedBox(height: 12),


              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  'images/about.png',
                  width: 200,
                  height: 150,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 18),
              const Text(
                'تطبيق مواعيد الجامعة',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),

              const Text(
                ' هذا التطبيق يساعد الطلبة على تنظيم مواعيد المحاضرات وإدارة المواعيد المؤجّلة والمنتهية بكل سهولة. تم تصميمه من قبل مجموعة من الطالبات للتواصل او الاستفسار عبر الايميل التالي : ',
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 20),

              ListTile(
                leading: const Icon(Icons.email),
                title: const Text('programers@gmil.com'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
