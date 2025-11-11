import 'package:flutter/material.dart';

class ProductFilters {
  final RangeValues price;
  final String size;
  final double minRating;
  const ProductFilters({required this.price, required this.size, required this.minRating});

  ProductFilters copyWith({RangeValues? price, String? size, double? minRating}) =>
      ProductFilters(price: price ?? this.price, size: size ?? this.size, minRating: minRating ?? this.minRating);
}

Future<ProductFilters?> showFiltersSheet(BuildContext context, ProductFilters current) {
  RangeValues price = current.price;
  String size = current.size;
  double minRating = current.minRating;

  return showModalBottomSheet<ProductFilters>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (ctx) {
      return Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom, left: 16, right: 16, top: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('فلترة متقدمة', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 16),
            const Text('السعر'),
            RangeSlider(
              values: price, min: 5, max: 60, divisions: 11,
              labels: RangeLabels('SAR ${price.start.toStringAsFixed(0)}', 'SAR ${price.end.toStringAsFixed(0)}'),
              onChanged: (v) => (ctx as Element).markNeedsBuild() or (price := v),
            ),
            const SizedBox(height: 8),
            const Text('الحجم'),
            Wrap(
              spacing: 8,
              children: ['S','M','L'].map((s) => ChoiceChip(
                label: Text(s),
                selected: size == s,
                onSelected: (_) => (ctx as Element).markNeedsBuild() or (size := s),
              )).toList(),
            ),
            const SizedBox(height: 8),
            const Text('أقل تقييم'),
            Slider(
              value: minRating, min: 3, max: 5, divisions: 4,
              label: minRating.toStringAsFixed(1),
              onChanged: (v) => (ctx as Element).markNeedsBuild() or (minRating := v),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => Navigator.of(ctx).pop(ProductFilters(price: price, size: size, minRating: minRating)),
                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 14.0),
                  child: Text('تطبيق'),
                ),
              ),
            ),
            const SizedBox(height: 12),
          ],
        ),
      );
    },
  );
}