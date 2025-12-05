// lib/pages/home_page.dart
import 'package:flutter/material.dart';
import '../helpers/storage.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Map<String, String>> schedules = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final s = await Storage.readSchedules();
    setState(() => schedules = s.where((e) => e['status'] == 'active').toList());
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

              Text('المواعيد الحالية', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.indigo)),


            ]),
            const SizedBox(height: 10),
            Expanded(
              child: schedules.isEmpty
                  ? const Center(child: Text('لا توجد مواعيد حاليا. اضغط + لإضافة مواعيد.'))
                  : ListView.builder(
                itemCount: schedules.length,
                itemBuilder: (ctx, i) {
                  final item = schedules[i];
                  return Card(
                    child: ListTile(
                      title: Text(item['subject'] ?? ''),
                      subtitle: Text(
                          '${item['day'] ?? ''} • ${item['time'] ?? ''}\n'
                              'القاعة: ${item['room'] ?? ''}\n'
                              'التاريخ: ${item['date'] ?? ''}'
                      ),

                      trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                        IconButton(
                          icon: const Icon(Icons.pause_circle),
                          tooltip: 'تأجيل',
                          onPressed: () async {
                            // set status postponed
                            schedules[i]['status'] = 'postponed';
                            final all = await Storage.readSchedules();
                            final idx = all.indexWhere((e) => e['id'] == schedules[i]['id']);
                            if (idx != -1) all[idx]['status'] = 'postponed';
                            await Storage.saveSchedules(all);
                            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تم تأجيل الموعد')));
                            _load();
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.check_circle_outline),
                          tooltip: 'تم الحضور',
                          onPressed: () async {
                            schedules[i]['status'] = 'done';
                            final all = await Storage.readSchedules();
                            final idx = all.indexWhere((e) => e['id'] == schedules[i]['id']);
                            if (idx != -1) all[idx]['status'] = 'done';
                            await Storage.saveSchedules(all);
                            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تم حضور الموعد')));
                            _load();
                          },
                        ),
                      ]),
                    ),
                  );
                },
              ),
            ),
          ]),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () async {
            await Navigator.pushNamed(context, '/schedules_manager');
            _load();
          },
          backgroundColor: Colors.indigo, // matching theme
          child: const Icon(Icons.add,color: Colors.white,),
        ),
      ),
    );
  }
}
