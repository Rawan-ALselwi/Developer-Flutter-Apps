import 'package:flutter/material.dart';

class SearchPage extends StatelessWidget {
  final List<String> allFlowers = [
    "ورد",
    "توليب",
    "قرنفل",
    "أقحوان",
    "ياسمين",
    "لافندر",
    "بنفسج",
    "دوار الشمس",
    "زنبق",
    "مرمية"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("قائمة الزهور"),
        backgroundColor: Color(0xFFFF8A65),
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(12),
        itemCount: allFlowers.length,
        itemBuilder: (context, index) {
          Color tileColor;
          switch (index % 4) {
            case 0:
              tileColor = Color(0xFF81D4FA); // أزرق فاتح
              break;
            case 1:
              tileColor = Color(0xFFFFCC80); // برتقالي فاتح
              break;
            case 2:
              tileColor = Color(0xFF80CBC4); // تركوازي فاتح
              break;
            default:
              tileColor = Color(0xFFA5D6A7); // أخضر فاتح
          }
          return Card(
            color: tileColor,
            child: ListTile(
              title: Text(allFlowers[index]),
              leading: Icon(Icons.local_florist, color: Colors.white),
            ),
          );
        },
      ),
    );
  }
}
