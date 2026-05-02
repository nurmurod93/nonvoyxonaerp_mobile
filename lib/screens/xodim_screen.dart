import 'package:flutter/material.dart';
import '../services/api_service.dart';

class XodimScreen extends StatefulWidget {
  const XodimScreen({super.key});

  @override
  State<XodimScreen> createState() => _XodimScreenState();
}

class _XodimScreenState extends State<XodimScreen> {
  final ApiService _api = ApiService();
  List<dynamic> xodimlar = [];
  bool _yuklanmoqda = true;
  String? _xato;

  @override
  void initState() {
    super.initState();
    _xodimlarniYukla();
  }

  Future<void> _xodimlarniYukla() async {
    try {
      if (!mounted) return;
      setState(() { _yuklanmoqda = true; _xato = null; });
      final data = await _api.get('Xodim');
      if (!mounted) return;
      setState(() { xodimlar = data; _yuklanmoqda = false; });
    } catch (e) {
      if (!mounted) return;
      setState(() { _xato = e.toString(); _yuklanmoqda = false; });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Xodimlar'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        actions: [
          IconButton(icon: const Icon(Icons.refresh), onPressed: _xodimlarniYukla),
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
          ElevatedButton(onPressed: _xodimlarniYukla, child: const Text('Qayta urinish')),
        ],
      ))
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: xodimlar.length,
        itemBuilder: (context, index) {
          final x = xodimlar[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.orange,
                child: Text(
                  (x['ism'] ?? x['familiya'] ?? 'X')[0],
                  style: const TextStyle(color: Colors.white),
                ),
              ),
              title: Text(
                '${x['ism'] ?? ''} ${x['familiya'] ?? ''}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(x['lavozim'] ?? ''),
              trailing: Text(
                x['telefon'] ?? '',
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.orange,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}