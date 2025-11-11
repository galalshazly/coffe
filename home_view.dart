import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../services/mock_api.dart';
import '../widgets/coffee_card.dart';
import '../state/cart_controller.dart';
import '../widgets/category_chips.dart';
import '../widgets/filters_bottom_sheet.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  String selected = 'الكل';
  final categories = const ['الكل','لاتيه','اسبريسو','كابتشينو','بارد'];
  ProductFilters filters = const ProductFilters(price: RangeValues(5, 60), size: 'M', minRating: 4);

  @override
  Widget build(BuildContext context) {
    final products = MockApi.featured();
    final cart = context.watch<CartController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('القهوة المميزة'),
        actions: [
          IconButton(icon: const Icon(Icons.tune), onPressed: () async {
            final res = await showFiltersSheet(context, filters);
            if (res != null) setState(() => filters = res);
          }),
          IconButton(icon: const Icon(Icons.shopping_bag_outlined), onPressed: () => context.push('/cart')),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 8),
                CategoryChips(
                  categories: categories,
                  selected: selected,
                  onSelect: (c) => setState(() => selected = c),
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
          SliverList.builder(
            itemCount: products.length,
            itemBuilder: (context, i) {
              final p = products[i];
              final matchCategory = selected == 'الكل' || p.title.contains(selected) || p.subtitle.contains(selected);
              final matchPrice = p.price >= filters.price.start && p.price <= filters.price.end;
              final matchRating = p.rating >= filters.minRating;
              if (!(matchCategory && matchPrice && matchRating)) return const SizedBox.shrink();
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: CoffeeCard(
                  product: p,
                  onTap: () => context.push('/product/${p.id}'),
                  onAdd: () => cart.add(p),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}