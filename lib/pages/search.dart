// lib/pages/search_page.dart
import 'package:flutter/material.dart';
import '../helpers/storage.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({Key? key}) : super(key: key);
  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  List<Map<String, String>> schedules = [];
  final _q = TextEditingController();

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final s = await Storage.readSchedules();
    setState(() => schedules = s);
  }

  @override
  Widget build(BuildContext context) {
    final q = _q.text.toLowerCase();
    final filtered = schedules.where((s) {
      return s['subject']!.toLowerCase().contains(q) || s['day']!.toLowerCase().contains(q);
    }).toList();

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(

          backgroundColor: Color(0xFFF9FAFF),
          title: const Text(
            'البحث عن المواعيد',
            style: TextStyle(color: Colors.indigo,fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),


        body: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
              children: [

                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade900),

                  ),
                  child: TextField(
                    controller: _q,
                    decoration: InputDecoration(
                      hintText: 'ابحث بالمادة أو اليوم',
                      prefixIcon: Icon(Icons.search, color: Colors.blueGrey),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                    ),
                    onChanged: (_) => setState(() {}),
                  ),
                ),

                const SizedBox(height: 12),
            Expanded(
              child: filtered.isEmpty ? const Center(child: Text('لا نتائج')) : ListView.builder(
                itemCount: filtered.length,
                itemBuilder: (ctx, i) {
                  final item = filtered[i];
                  return Card(
                    child: ListTile(
                      title: Text(item['subject'] ?? ''),
                      subtitle: Text(
                          '${item['day'] ?? ''} • ${item['time'] ?? ''}\n'
                              'القاعة: ${item['room'] ?? ''}\n'
                              'التاريخ: ${item['date'] ?? ''}'
                      ),
                    ),
                  );
                },
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
