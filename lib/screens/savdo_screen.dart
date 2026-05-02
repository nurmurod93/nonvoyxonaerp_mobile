import 'package:flutter/material.dart';
import '../services/api_service.dart';

class SavdoScreen extends StatefulWidget {
  const SavdoScreen({super.key});

  @override
  State<SavdoScreen> createState() => _SavdoScreenState();
}

class _SavdoScreenState extends State<SavdoScreen> {
  final ApiService _api = ApiService();
  List<dynamic> savdolar = [];
  bool _yuklanmoqda = true;
  String? _xato;

  @override
  void initState() {
    super.initState();
    _savdolarniYukla();
  }

  Future<void> _savdolarniYukla() async {
    try {
      if (!mounted) return;
      setState(() { _yuklanmoqda = true; _xato = null; });
      final data = await _api.get('Savdo');
      if (!mounted) return;
      setState(() { savdolar = data; _yuklanmoqda = false; });
    } catch (e) {
      if (!mounted) return;
      setState(() { _xato = e.toString(); _yuklanmoqda = false; });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Savdo'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        actions: [
          IconButton(icon: const Icon(Icons.refresh), onPressed: _savdolarniYukla),
        ],
      ),
      body: _yuklanmoqda
          ? const Center(child: CircularProgressIndicator())
          : _xato != null
          ? Center(child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error, color: Colors.red, size: 48),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(_xato!, style: const TextStyle(color: Colors.red, fontSize: 12)),
          ),
          ElevatedButton(onPressed: _savdolarniYukla, child: const Text('Qayta urinish')),
        ],
      ))
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: savdolar.length,
        itemBuilder: (context, index) {
          final s = savdolar[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.green,
                child: Text('#${s['id']}', style: const TextStyle(color: Colors.white, fontSize: 12)),
              ),
              title: Text('${s['umumiyNarx'] ?? s['summa'] ?? 0} so\'m',
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(s['sana'] ?? ''),
              trailing: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.green.shade100,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(s['tolovTuri'] ?? 'Naqd',
                    style: const TextStyle(color: Colors.green)),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.green,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}