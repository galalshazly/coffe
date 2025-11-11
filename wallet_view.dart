import 'package:flutter/material.dart';
import '../services/wallet_service.dart';

class WalletView extends StatefulWidget {
  const WalletView({super.key});

  @override
  State<WalletView> createState() => _WalletViewState();
}

class _WalletViewState extends State<WalletView> {
  final wallet = WalletService();

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('المحفظة')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: cs.primary, borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('رصيدك الحالي', style: TextStyle(color: Colors.white70)),
                Text('SAR ${wallet.balance.toStringAsFixed(0)}', style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () { setState(() { wallet.addCredit(50, title: 'شحن المحفظة'); }); },
            child: const Padding(padding: EdgeInsets.symmetric(vertical: 12.0), child: Text('شحن 50 ريال')),
          ),
          const SizedBox(height: 8),
          const Text('السجل', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          ...wallet.history.map((e) => ListTile(
            leading: CircleAvatar(backgroundColor: e.amount >= 0 ? Colors.green : Colors.red, child: const Icon(Icons.account_balance_wallet, color: Colors.white)),
            title: Text(e.title),
            subtitle: Text('${e.date.toLocal()}'.split('.').first),
            trailing: Text((e.amount >= 0 ? '+ ' : '- ') + 'SAR ${e.amount.abs().toStringAsFixed(0)}'),
          ))
        ],
      ),
    );
  }
}