import 'package:flutter/material.dart';

class CategoryChips extends StatelessWidget {
  final List<String> categories;
  final String selected;
  final void Function(String) onSelect;
  const CategoryChips({super.key, required this.categories, required this.selected, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final c = categories[i];
          final active = c == selected;
          return ChoiceChip(
            label: Text(c),
            selected: active,
            onSelected: (_) => onSelect(c),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          );
        },
      ),
    );
  }
}