// lib/pages/help_page.dart
import 'package:flutter/material.dart';

class HelpPage extends StatelessWidget {
  const HelpPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('المساعدة'),
          backgroundColor: Colors.indigo,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Image.asset(
                'images/help.png',
                width: 200,
                height: 200,
                fit: BoxFit.cover,
              ),

              const SizedBox(height: 20),

              const Text(
                'مرحبًا بك في تطبيق مواعيد الجامعة!',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 14),

              const Text(
                'هذا التطبيق يساعدك على تنظيم مواعيد محاضراتك وإدارة المواعيد المؤجّلة والمنتهية.',
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 20),

              const Align(
                alignment: Alignment.centerRight,
                child: Text('كيفية استخدام التطبيق:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 10),

              bullet('إضافة مواعيد جديدة من زر الإضافة (+).'),
              bullet('تأجيل الموعد من أيقونة التأجيل.'),
              bullet('وضع الموعد كمنتهي من أيقونة الصح.'),
              bullet('البحث عن موعد من صفحة البحث.'),
              bullet('عرض المؤجّلات والمنتهيات من التنقل السفلي.'),
              bullet('تعديل الحساب من صفحة الإعدادات.'),
            ],
          ),
        ),
      ),
    );
  }

  Widget bullet(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('•  ', style: TextStyle(fontSize: 20)),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}
