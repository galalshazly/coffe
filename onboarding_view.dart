import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../widgets/primary_button.dart';

class OnboardingView extends StatelessWidget {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Spacer(),
            Icon(Icons.coffee, size: 96, color: cs.primary),
            const SizedBox(height: 24),
            const Text('أهلاً بك في عالم القهوة', textAlign: TextAlign.center, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('استكشف أنواع القهوة واطلبها بسهولة وسرعة', textAlign: TextAlign.center),
            const Spacer(),
            PrimaryButton(label: 'ابدأ', onPressed: () => context.go('/')),
          ],
        ),
      ),
    );
  }
}