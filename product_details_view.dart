import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../services/mock_api.dart';
import '../state/cart_controller.dart';
import '../widgets/qty_stepper.dart';

class ProductDetailsView extends StatefulWidget {
  final String productId;
  const ProductDetailsView({super.key, required this.productId});

  @override
  State<ProductDetailsView> createState() => _ProductDetailsViewState();
}

class _ProductDetailsViewState extends State<ProductDetailsView> {
  late Product product;
  int qty = 1;
  String size = 'M';
  final sizes = const ['S','M','L'];

  @override
  void initState() {
    super.initState();
    product = MockApi.featured().firstWhere((e) => e.id == widget.productId);
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartController>();
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: Text(product.title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Hero(
            tag: 'pimg-${product.id}',
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(product.imageUrl, height: 240, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(height: 16),
          Text(product.subtitle),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            children: sizes.map((s) => ChoiceChip(
              label: Text('حجم $s'),
              selected: size == s,
              onSelected: (_) => setState(() => size = s),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
            )).toList(),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('SAR ${product.price.toStringAsFixed(0)}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
              QtyStepper(value: qty, onChanged: (v) => setState(() => qty = v)),
            ],
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: () {
              for (var i = 0; i < qty; i++) { cart.add(product); }
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('تمت إضافة ${product.title} إلى السلة')),
              );
            },
            child: const Padding(
              padding: EdgeInsets.symmetric(vertical: 14.0),
              child: Text('أضف إلى السلة'),
            ),
          ),
          const SizedBox(height: 12),
          OutlinedButton(
            onPressed: () {}, child: const Padding(
              padding: EdgeInsets.symmetric(vertical: 14.0),
              child: Text('إضافة للمفضلة'),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.of(context).pushNamed('/cart'),
        icon: const Icon(Icons.shopping_bag_outlined),
        label: const Text('عرض السلة'),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: FilledButton(
          onPressed: () => Navigator.of(context).pushNamed('/checkout'),
          style: FilledButton.styleFrom(backgroundColor: cs.primary),
          child: const Padding(
            padding: EdgeInsets.symmetric(vertical: 14.0),
            child: Text('اشترِ الآن'),
          ),
        ),
      ),
    );
  }
}