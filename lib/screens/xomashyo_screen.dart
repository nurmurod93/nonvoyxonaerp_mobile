import 'package:flutter/material.dart';

class XomashyoScreen extends StatefulWidget {
  const XomashyoScreen({super.key});

  @override
  State<XomashyoScreen> createState() => _XomashyoScreenState();
}

class _XomashyoScreenState extends State<XomashyoScreen> {
  List<Map<String, dynamic>> xomashyolar = [
    {'nomi': 'Un', 'miqdor': 500, 'birligi': 'kg', 'minimal': 100},
    {'nomi': 'Shakar', 'miqdor': 50, 'birligi': 'kg', 'minimal': 100},
    {'nomi': 'Tuxum', 'miqdor': 200, 'birligi': 'dona', 'minimal': 50},
    {'nomi': 'Yog\'', 'miqdor': 30, 'birligi': 'litr', 'minimal': 20},
    {'nomi': 'Tuz', 'miqdor': 10, 'birligi': 'kg', 'minimal': 5},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Xomashyo'),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: xomashyolar.length,
        itemBuilder: (context, index) {
          final x = xomashyolar[index];
          bool kam = x['miqdor'] < x['minimal'];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: kam ? Colors.red : Colors.green,
                child: Text(x['nomi'][0], style: const TextStyle(color: Colors.white)),
              ),
              title: Text(x['nomi'], style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('Minimal: ${x['minimal']} ${x['birligi']}'),
              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('${x['miqdor']} ${x['birligi']}',
                      style: TextStyle(fontWeight: FontWeight.bold, color: kam ? Colors.red : Colors.green)),
                  if (kam) const Text('Kam!', style: TextStyle(color: Colors.red, fontSize: 12)),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.red,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}