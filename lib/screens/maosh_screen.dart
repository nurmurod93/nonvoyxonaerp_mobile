import 'package:flutter/material.dart';

class MaoshScreen extends StatefulWidget {
  const MaoshScreen({super.key});

  @override
  State<MaoshScreen> createState() => _MaoshScreenState();
}

class _MaoshScreenState extends State<MaoshScreen> {
  List<Map<String, dynamic>> maoshlar = [
    {'ism': 'Alisher Karimov', 'lavozim': 'Novvoy', 'maosh': 3000000, 'tolandi': true},
    {'ism': 'Malika Rahimova', 'lavozim': 'Kassir', 'maosh': 2500000, 'tolandi': true},
    {'ism': 'Jasur Toshmatov', 'lavozim': 'Haydovchi', 'maosh': 2000000, 'tolandi': false},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Maosh'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // Umumiy maosh
          Container(
            width: double.infinity,
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.indigo,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Column(
              children: [
                Text('Umumiy maosh fondi', style: TextStyle(color: Colors.white70)),
                SizedBox(height: 8),
                Text('7,500,000 so\'m', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          // Xodimlar ro'yxati
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: maoshlar.length,
              itemBuilder: (context, index) {
                final m = maoshlar[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.indigo,
                      child: Text(m['ism'][0], style: const TextStyle(color: Colors.white)),
                    ),
                    title: Text(m['ism'], style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('${m['lavozim']} • ${m['maosh']} so\'m'),
                    trailing: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: m['tolandi'] ? Colors.green.shade100 : Colors.red.shade100,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        m['tolandi'] ? 'Berildi' : 'Kutilmoqda',
                        style: TextStyle(color: m['tolandi'] ? Colors.green : Colors.red, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}