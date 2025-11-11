import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../state/cart_controller.dart';
import '../services/coupon_service.dart';
import '../services/wallet_service.dart';

class CheckoutView extends StatefulWidget {
  const CheckoutView({super.key});

  @override
  State<CheckoutView> createState() => _CheckoutViewState();
}

class _CheckoutViewState extends State<CheckoutView> {
  final wallet = WalletService();
  final txt = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartController>();
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('الدفع')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Coupon Input
            Row(
              children: [
                Expanded(child: TextField(controller: txt, decoration: const InputDecoration(hintText: 'أدخل كود الكوبون'))),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: () {
                    final svc = CouponService();
                    final c = svc.find(txt.text.trim());
                    if (c == null) {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('الكوبون غير صالح')));
                    } else {
                      cart.applyCoupon(c);
                      setState(() {});
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تم تطبيق الكوبون')));
                    }
                  },
                  child: const Text('تطبيق'),
                ),
              ],
            ),
            TextButton(
              onPressed: () => context.push('/coupons'),
              child: const Text('عرض الكوبونات المتاحة'),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: cs.surface, borderRadius: BorderRadius.circular(12)),
              child: Column(
                children: [
                  _row('المجموع الجزئي', cart.subtotal),
                  if (cart.coupon != null) _row('خصم (${cart.coupon!.code})', -cart.discount),
                  _row('التوصيل', cart.delivery),
                  const Divider(height: 24),
                  _rowBold('الإجمالي', cart.total),
                ],
              ),
            ),
            const Spacer(),
            FilledButton(
              onPressed: cart.items.isEmpty ? null : () {
                final ok = wallet.pay(cart.total, title: 'طلب جديد');
                if (ok) {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تم الدفع عبر المحفظة')));
                  cart.clear();
                  context.go('/orders');
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('الرصيد غير كافٍ')));
                }
              },
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 14.0),
                child: Text('ادفع من المحفظة'),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _row(String label, double value) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(label),
      Text('SAR ${value.toStringAsFixed(0)}'),
    ]),
  );

  Widget _rowBold(String label, double value) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
      Text('SAR ${value.toStringAsFixed(0)}', style: const TextStyle(fontWeight: FontWeight.bold)),
    ]),
  );
}