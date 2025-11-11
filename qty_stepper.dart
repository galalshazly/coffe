import 'package:flutter/material.dart';

class QtyStepper extends StatelessWidget {
  final int value;
  final void Function(int) onChanged;
  const QtyStepper({super.key, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Row(
      children: [
        _btn(Icons.remove, () => onChanged(value > 1 ? value - 1 : 1), cs),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: Text('$value', style: const TextStyle(fontWeight: FontWeight.bold)),
        ),
        _btn(Icons.add, () => onChanged(value + 1), cs),
      ],
    );
  }

  Widget _btn(IconData icon, VoidCallback onTap, ColorScheme cs) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 32, height: 32,
        decoration: BoxDecoration(
          color: cs.surfaceContainerHighest, borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 18),
      ),
    );
  }
}