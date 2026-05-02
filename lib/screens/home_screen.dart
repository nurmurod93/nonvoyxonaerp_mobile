import 'package:flutter/material.dart';
import 'maxsulot_screen.dart';
import 'savdo_screen.dart';
import 'xodim_screen.dart';
import 'kassa_screen.dart';
import 'tochka_screen.dart';
import 'ishlab_chiqarish_screen.dart';
import 'maosh_screen.dart';
import 'xomashyo_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text('🍞 NonvoyxonaERP'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: [
            _menuCard(context, 'Maxsulotlar', Icons.inventory, Colors.blue, () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const MaxsulotScreen()));
            }),
            _menuCard(context, 'Savdo', Icons.point_of_sale, Colors.green, () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const SavdoScreen()));
            }),
            _menuCard(context, 'Xodimlar', Icons.people, Colors.orange, () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const XodimScreen()));
            }),
            _menuCard(context, 'Xomashyo', Icons.warehouse, Colors.red, () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const XomashyoScreen()));
            }),
            _menuCard(context, 'Kassa', Icons.account_balance_wallet, Colors.teal, () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const KassaScreen()));
            }),
            _menuCard(context, 'Tochkalar', Icons.location_on, Colors.cyan, () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const TochkaScreen()));
            }),
            _menuCard(context, 'Ishlab Chiqarish', Icons.factory, Colors.brown, () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const IshlabChiqarishScreen()));
            }),
            _menuCard(context, 'Maosh', Icons.payments, Colors.indigo, () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const MaoshScreen()));
            }),
          ],
        ),
      ),
    );
  }

  Widget _menuCard(BuildContext context, String title, IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(color: color.withOpacity(0.4), blurRadius: 8, offset: const Offset(0, 4)),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 48, color: Colors.white),
            const SizedBox(height: 12),
            Text(title, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}