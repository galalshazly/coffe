import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class OrdersView extends StatelessWidget {
  const OrdersView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('طلباتي')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ListTile(
            leading: const CircleAvatar(child: Icon(Icons.local_cafe)),
            title: const Text('طلب #10021'),
            subtitle: const Text('قيد التحضير • 2 صنف'),
            trailing: TextButton(onPressed: () => context.push('/track/10021'), child: const Text('تتبع')),
          ),
          ListTile(
            leading: const CircleAvatar(child: Icon(Icons.local_cafe)),
            title: const Text('طلب #10018'),
            subtitle: const Text('تم التوصيل • 3 أصناف'),
            trailing: TextButton(onPressed: () {}, child: const Text('إعادة الطلب')),
          ),
        ],
      ),
    );
  }
}