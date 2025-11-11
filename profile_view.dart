import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('حسابي')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              CircleAvatar(radius: 28, backgroundColor: cs.primary, child: const Icon(Icons.person, color: Colors.white)),
              const SizedBox(width: 12),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('ضيفنا الكريم', style: TextStyle(fontWeight: FontWeight.bold)),
                  Text('example@mail.com'),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          ListTile(leading: const Icon(Icons.account_balance_wallet_outlined), title: const Text('المحفظة'), onTap: () => context.push('/wallet')),
          ListTile(leading: const Icon(Icons.local_offer_outlined), title: const Text('الكوبونات'), onTap: () => context.push('/coupons')),
          const ListTile(leading: Icon(Icons.location_on_outlined), title: Text('العناوين')),
          const ListTile(leading: Icon(Icons.payment_outlined), title: Text('طرق الدفع')),
          const ListTile(leading: Icon(Icons.settings_outlined), title: Text('الإعدادات')),
          const ListTile(leading: Icon(Icons.logout), title: Text('تسجيل الخروج')),
        ],
      ),
    );
  }
}