import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../state/cart_controller.dart';
import '../widgets/qty_stepper.dart';

class CartView extends StatelessWidget {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartController>();
    return Scaffold(
      appBar: AppBar(title: const Text('السلة')),
      body: cart.items.isEmpty
          ? const Center(child: Text('سلتك فارغة حالياً'))
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                ...cart.items.map((e) => Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surface,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(e.product.imageUrl, width: 64, height: 64, fit: BoxFit.cover),
                      ),
                      const SizedBox(width: 12),
                      Expanded(child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(e.product.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                          Text('SAR ${e.product.price.toStringAsFixed(0)}'),
                        ],
                      )),
                      QtyStepper(value: e.qty, onChanged: (v) => cart.setQty(e.product, v)),
                      IconButton(icon: const Icon(Icons.delete_outline), onPressed: () => cart.remove(e.product)),
                    ],
                  ),
                )),
                const SizedBox(height: 12),
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  const Text('المجموع الجزئي'), Text('SAR ${cart.subtotal.toStringAsFixed(0)}'),
                ]),
                const SizedBox(height: 4),
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  const Text('التوصيل'), Text('SAR ${cart.delivery.toStringAsFixed(0)}'),
                ]),
                const Divider(height: 24),
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  const Text('الإجمالي', style: TextStyle(fontWeight: FontWeight.bold)),
                  Text('SAR ${cart.total.toStringAsFixed(0)}', style: const TextStyle(fontWeight: FontWeight.bold)),
                ]),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: cart.items.isEmpty ? null : () => context.push('/checkout'),
                  child: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 14.0),
                    child: Text('إتمام الشراء'),
                  ),
                )
              ],
            ),
    );
  }
}