// lib/pages/schedules_manager_page.dart
import 'package:flutter/material.dart';
import '../helpers/storage.dart';

class SchedulesManagerPage extends StatefulWidget {
  const SchedulesManagerPage({Key? key}) : super(key: key);
  @override
  State<SchedulesManagerPage> createState() => _SchedulesManagerPageState();
}

class _SchedulesManagerPageState extends State<SchedulesManagerPage> {
  List<Map<String, String>> schedules = [];
  final _search = TextEditingController();

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final s = await Storage.readSchedules();
    setState(() => schedules = s);
  }

  Future<void> _saveAll() async => await Storage.saveSchedules(schedules);

  void _addDialog() {
    final subj = TextEditingController();
    final day = TextEditingController();
    final time = TextEditingController();
    final room = TextEditingController();
    final date = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: const Text('إضافة موعد'),
          content: SingleChildScrollView(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              TextField(controller: subj, decoration: const InputDecoration(labelText: 'المادة')),
              TextField(controller: day, decoration: const InputDecoration(labelText: 'اليوم')),
              TextField(controller: time, decoration: const InputDecoration(labelText: 'الوقت')),
              TextField(controller: room, decoration: const InputDecoration(labelText: 'القاعة')),
              TextField(controller: date, decoration: const InputDecoration(labelText: 'التاريخ')),
            ]),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('إلغاء')),
            ElevatedButton(
              onPressed: () {
                final id = DateTime.now().millisecondsSinceEpoch.toString();
                schedules.add({
                  'id': id,
                  'subject': subj.text,
                  'day': day.text,
                  'time': time.text,
                  'room': room.text,
                  'date': date.text,
                  'status': 'active'
                });
                _saveAll();
                setState(() {});
                Navigator.pop(context);
              },
              child: const Text('حفظ'),
            ),
          ],
        ),
      ),
    );
  }

  void _editDialog(int index) {
    final item = schedules[index];
    final subj = TextEditingController(text: item['subject']);
    final day = TextEditingController(text: item['day']);
    final time = TextEditingController(text: item['time']);
    final room = TextEditingController(text: item['room']);
    final date = TextEditingController(text: item['date']);

    showDialog(
      context: context,
      builder: (_) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: const Text('تعديل الموعد'),
          content: SingleChildScrollView(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              TextField(controller: subj, decoration: const InputDecoration(labelText: 'المادة')),
              TextField(controller: day, decoration: const InputDecoration(labelText: 'اليوم')),
              TextField(controller: time, decoration: const InputDecoration(labelText: 'الوقت')),
              TextField(controller: room, decoration: const InputDecoration(labelText: 'القاعة')),
              TextField(controller: date, decoration: const InputDecoration(labelText: 'التاريخ')),
            ]),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('إلغاء')),
            ElevatedButton(
              onPressed: () {
                schedules[index] = {
                  'id': item['id']!,
                  'subject': subj.text,
                  'day': day.text,
                  'time': time.text,
                  'room': room.text,
                  'date': date.text,
                  'status': item['status'] ?? 'active'
                };
                _saveAll();
                setState(() {});
                Navigator.pop(context);
              },
              child: const Text('حفظ'),
            ),
          ],
        ),
      ),
    );
  }

  void _deleteConfirm(int index) {
    showDialog(
      context: context,
      builder: (_) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: const Text('حذف'),
          content: const Text('هل تريد حذف هذا الموعد؟'),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('لا')),
            ElevatedButton(
              onPressed: () {
                schedules.removeAt(index);
                _saveAll();
                setState(() {});
                Navigator.pop(context);
              },
              child: const Text('نعم'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final q = _search.text.toLowerCase();
    final filtered = schedules.where((s) {
      return s['subject']!.toLowerCase().contains(q) || s['day']!.toLowerCase().contains(q);
    }).toList();

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('إدارة المواعيد')),
        body: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(children: [


            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.grey.shade600),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  )
                ],
              ),
              child: TextField(
                controller: _search,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.search),
                  hintText: 'بحث بالمادة أو اليوم',
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                ),
                onChanged: (_) => setState(() {}),
              ),
            ),

            const SizedBox(height: 12),

            Expanded(
              child: filtered.isEmpty
                  ? const Center(child: Text('لا توجد بيانات'))
                  : ListView.builder(
                itemCount: filtered.length,
                itemBuilder: (ctx, i) {
                  final item = filtered[i];
                  final index = schedules.indexWhere((e) => e['id'] == item['id']);

                  return Card(
                    child: ListTile(
                      title: Text(item['subject'] ?? ''),
                      subtitle: Text(
                        '${item['day'] ?? ''} • ${item['time'] ?? ''}\n'
                            'القاعة: ${item['room'] ?? ''}\n'
                            'التاريخ: ${item['date'] ?? ''}',
                      ),
                      isThreeLine: true,
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(icon: const Icon(Icons.edit), onPressed: () => _editDialog(index)),
                          IconButton(icon: const Icon(Icons.delete), onPressed: () => _deleteConfirm(index)),
                        ],
                      ),
                    ),
                  );
                },
              ),
            )
          ]),
        ),

        floatingActionButton: FloatingActionButton(
          backgroundColor: Colors.indigo,
          onPressed: _addDialog,
          child: const Icon(Icons.add, color: Colors.white),
        ),
      ),
    );
  }
}
