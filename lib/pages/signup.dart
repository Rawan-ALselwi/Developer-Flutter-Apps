// lib/pages/signup_page.dart
import 'package:flutter/material.dart';
import '../helpers/storage.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({Key? key}) : super(key: key);
  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();
  final _user = TextEditingController();
  final _pass = TextEditingController();

  Future<void> _create() async {
    if (!_formKey.currentState!.validate()) return;
    await Storage.saveUser({'username': _user.text.trim(), 'password': _pass.text});
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تم إنشاء الحساب')));
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('إنشاء حساب'),
          backgroundColor: Colors.indigo,
        ),
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Card(
              elevation: 8,
              margin: const EdgeInsets.all(20),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Form(
                  key: _formKey,
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    TextFormField(
                      controller: _user,
                      decoration: const InputDecoration(labelText: 'اسم المستخدم'),
                      validator: (v) => (v == null || v.trim().isEmpty) ? 'أدخل اسم المستخدم' : null,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _pass,
                      obscureText: true,
                      decoration: const InputDecoration(labelText: 'كلمة المرور '),
                      validator: (v) {
                        if (v == null || v.isEmpty) return 'أدخل كلمة المرور';
                        if (v.length < 8) return 'كلمة المرور يجب أن تكون 8 خانات على الأقل';
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(onPressed: _create, child: const Text('إنشاء')),
                  ]),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
