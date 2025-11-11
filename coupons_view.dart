import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/coupon_service.dart';
import '../state/cart_controller.dart';

class CouponsView extends StatelessWidget {
  const CouponsView({super.key});

  @override
  Widget build(BuildContext context) {
    final svc = CouponService();
    final cart = context.watch<CartController>();
    final all = svc.all();

    return Scaffold(
      appBar: AppBar(title: const Text('الكوبونات')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: all.length,
        separatorBuilder: (_, __) => const Divider(),
        itemBuilder: (context, i) {
          final c = all[i];
          return ListTile(
            leading: const Icon(Icons.local_offer_outlined),
            title: Text(c.code, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(c.percentOff != null ? '${(c.percentOff! * 100).toStringAsFixed(0)}% خصم' : 'خصم ${c.flatOff} ريال'),
            trailing: FilledButton(
              onPressed: () { cart.applyCoupon(c); Navigator.of(context).pop(); },
              child: const Text('تطبيق'),
            ),
          );
        },
      ),
    );
  }
}