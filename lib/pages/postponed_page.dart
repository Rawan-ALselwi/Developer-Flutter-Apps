// lib/pages/postponed_page.dart
import 'package:flutter/material.dart';
import '../helpers/storage.dart';

class PostponedPage extends StatefulWidget {
  const PostponedPage({Key? key}) : super(key: key);
  @override
  State<PostponedPage> createState() => _PostponedPageState();
}

class _PostponedPageState extends State<PostponedPage> {
  List<Map<String, String>> items = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final all = await Storage.readSchedules();
    setState(() => items = all.where((e) => e['status'] == 'postponed').toList());
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(backgroundColor: Color(0xFFF9FAFF),
          title: const Text(
            'المواعيد المؤجلة',
            style: TextStyle(color: Colors.indigo,fontSize: 20, fontWeight: FontWeight.bold),
              )
            ),

            body: Padding(
          padding: const EdgeInsets.all(12),
          child: items.isEmpty ? const Center(child: Text('لا توجد مواعيد مؤجّلة')) :
          ListView.builder(
            itemCount: items.length,
            itemBuilder: (_, i) {
              final it = items[i];
              return Card(
                child: ListTile(
                  title: Text(it['subject'] ?? ''),
                  subtitle: Text(
                      '${it['day'] ?? ''} • ${it['time'] ?? ''}\n'
                          'القاعة: ${it['room'] ?? ''}\n'
                          'التاريخ: ${it['date'] ?? ''}'
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
