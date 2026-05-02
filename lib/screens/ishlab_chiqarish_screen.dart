import 'package:flutter/material.dart';

class IshlabChiqarishScreen extends StatefulWidget {
  const IshlabChiqarishScreen({super.key});

  @override
  State<IshlabChiqarishScreen> createState() => _IshlabChiqarishScreenState();
}

class _IshlabChiqarishScreenState extends State<IshlabChiqarishScreen> {
  List<Map<String, dynamic>> buyurtmalar = [
    {'mahsulot': 'Baton', 'miqdor': 100, 'status': 'Bajarildi', 'sana': '02.05.2026'},
    {'mahsulot': 'Bulka', 'miqdor': 200, 'status': 'Jarayonda', 'sana': '02.05.2026'},
    {'mahsulot': 'Tort', 'miqdor': 10, 'status': 'Kutilmoqda', 'sana': '03.05.2026'},
  ];

  Color _statusColor(String status) {
    switch (status) {
      case 'Bajarildi': return Colors.green;
      case 'Jarayonda': return Colors.orange;
      default: return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ishlab Chiqarish'),
        backgroundColor: Colors.brown,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: buyurtmalar.length,
        itemBuilder: (context, index) {
          final b = buyurtmalar[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.brown,
                child: Text(b['mahsulot'][0], style: const TextStyle(color: Colors.white)),
              ),
              title: Text(b['mahsulot'], style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('Miqdor: ${b['miqdor']} dona • ${b['sana']}'),
              trailing: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: _statusColor(b['status']).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(b['status'], style: TextStyle(color: _statusColor(b['status']), fontWeight: FontWeight.bold)),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.brown,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}