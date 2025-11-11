import 'package:flutter/foundation.dart';
import '../models/cart_item.dart';
import '../models/product.dart';
import '../services/coupon_service.dart';

class CartController extends ChangeNotifier {
  final List<CartItem> _items = [];
  Coupon? _coupon;

  List<CartItem> get items => List.unmodifiable(_items);
  Coupon? get coupon => _coupon;

  void add(Product p) {
    final idx = _items.indexWhere((e) => e.product.id == p.id);
    if (idx >= 0) {
      _items[idx].qty += 1;
    } else {
      _items.add(CartItem(product: p));
    }
    notifyListeners();
  }

  void remove(Product p) {
    _items.removeWhere((e) => e.product.id == p.id);
    notifyListeners();
  }

  void setQty(Product p, int q) {
    final idx = _items.indexWhere((e) => e.product.id == p.id);
    if (idx >= 0) {
      _items[idx].qty = q.clamp(1, 99);
      notifyListeners();
    }
  }

  double get subtotal => _items.fold(0.0, (a, e) => a + e.lineTotal);
  double get delivery => _items.isEmpty ? 0 : 7.0;
  double get discount => _coupon?.discountFor(subtotal) ?? 0.0;
  double get total => (subtotal - discount) + delivery;

  void clear() {
    _items.clear();
    _coupon = null;
    notifyListeners();
  }

  void applyCoupon(Coupon? c) {
    _coupon = c;
    notifyListeners();
  }
}