import 'package:flutter/material.dart';
import '../services/api_service.dart';

class MaxsulotScreen extends StatefulWidget {
  const MaxsulotScreen({super.key});

  @override
  State<MaxsulotScreen> createState() => _MaxsulotScreenState();
}

class _MaxsulotScreenState extends State<MaxsulotScreen> {
  final ApiService _api = ApiService();
  List<dynamic> maxsulotlar = [];
  bool _yuklanmoqda = true;
  String? _xato;

  @override
  void initState() {
    super.initState();
    _maxsulotlarniYukla();
  }

  Future<void> _maxsulotlarniYukla() async {
    try {
      if(!mounted) return;
      setState(() { _yuklanmoqda = true; _xato = null; });
      final data = await _api.get('Maxsulotlar');
      if(!mounted) return;
      setState(() { maxsulotlar = data; _yuklanmoqda = false; });
    } catch (e) {
      if(!mounted) return;
      setState(() { _xato = e.toString(); _yuklanmoqda = false; });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Maxsulotlar'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _maxsulotlarniYukla,
          ),
        ],
      ),
      body: _yuklanmoqda
          ? const Center(child: CircularProgressIndicator())
          : _xato != null
          ? Center(child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error, color: Colors.red, size: 48),
          const SizedBox(height: 16),
          Text('Xato yuz berdi', style: const TextStyle(fontSize: 18)),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(_xato!, style: const TextStyle(color: Colors.red, fontSize:(12))),
          ),
          ElevatedButton(onPressed: _maxsulotlarniYukla, child: const Text('Qayta urinish')),
        ],
      ))
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: maxsulotlar.length,
        itemBuilder: (context, index) {
          final m = maxsulotlar[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.blue,
                child: Text(m['nomi'][0], style: const TextStyle(color: Colors.white)),
              ),
              title: Text(m['nomi'], style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(m['kategoryasi'] ?? ''),
              trailing: Text('${m['narxi']} so\'m',
                  style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.blue,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}