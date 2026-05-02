import 'package:flutter/material.dart';

class TochkaScreen extends StatefulWidget {
  const TochkaScreen({super.key});

  @override
  State<TochkaScreen> createState() => _TochkaScreenState();
}

class _TochkaScreenState extends State<TochkaScreen> {
  List<Map<String, dynamic>> tochkalar = [
    {'nomi': 'Yunusobod filiali', 'manzil': 'Yunusobod 5-kvartal', 'aktiv': true},
    {'nomi': 'Chilonzor filiali', 'manzil': 'Chilonzor 9-kvartal', 'aktiv': true},
    {'nomi': 'Mirzo Ulugbek', 'manzil': 'MU tumani, 12-uy', 'aktiv': false},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tochkalar'),
        backgroundColor: Colors.cyan,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: tochkalar.length,
        itemBuilder: (context, index) {
          final t = tochkalar[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: t['aktiv'] ? Colors.cyan : Colors.grey,
                child: const Icon(Icons.location_on, color: Colors.white),
              ),
              title: Text(t['nomi'], style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(t['manzil']),
              trailing: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: t['aktiv'] ? Colors.cyan.shade100 : Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(t['aktiv'] ? 'Aktiv' : 'Nofaol',
                    style: TextStyle(color: t['aktiv'] ? Colors.cyan.shade800 : Colors.grey)),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.cyan,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}