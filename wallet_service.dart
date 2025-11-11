class WalletEntry {
  final String id;
  final String title;
  final double amount; // +credit / -debit
  final DateTime date;
  WalletEntry({required this.id, required this.title, required this.amount, required this.date});
}

class WalletService {
  double _balance = 120.0;
  final List<WalletEntry> _history = [
    WalletEntry(id: 'w1', title: 'إيداع', amount: 200, date: DateTime.now().subtract(const Duration(days: 5))),
    WalletEntry(id: 'w2', title: 'طلب #10018', amount: -54, date: DateTime.now().subtract(const Duration(days: 2))),
  ];

  double get balance => _balance;
  List<WalletEntry> get history => List.unmodifiable(_history);

  void addCredit(double amount, {String title = 'إيداع'}) {
    _balance += amount;
    _history.insert(0, WalletEntry(id: DateTime.now().millisecondsSinceEpoch.toString(), title: title, amount: amount, date: DateTime.now()));
  }

  bool pay(double amount, {String title = 'دفع'}) {
    if (_balance >= amount) {
      _balance -= amount;
      _history.insert(0, WalletEntry(id: DateTime.now().millisecondsSinceEpoch.toString(), title: title, amount: -amount, date: DateTime.now()));
      return true;
    }
    return false;
  }
}