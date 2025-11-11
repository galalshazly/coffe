class Coupon {
  final String code;
  final double? percentOff; // 0.2 = 20%
  final double? flatOff; // SAR amount
  final double minSubtotal;
  final DateTime? expiresAt;

  const Coupon({required this.code, this.percentOff, this.flatOff, this.minSubtotal = 0, this.expiresAt});

  double discountFor(double subtotal) {
    if (subtotal < minSubtotal) return 0;
    double d = 0;
    if (percentOff != null) d += subtotal * percentOff!;
    if (flatOff != null) d += flatOff!;
    return d;
  }

  bool get isExpired => expiresAt != null && DateTime.now().isAfter(expiresAt!);
}

class CouponService {
  final List<Coupon> _coupons = const [
    Coupon(code: 'COFFEE20', percentOff: .2, minSubtotal: 30),
    Coupon(code: 'LATTE10', flatOff: 10, minSubtotal: 25),
    Coupon(code: 'B1G1', flatOff: 15, minSubtotal: 40), // example
  ];

  Coupon? find(String code) {
    try {
      final c = _coupons.firstWhere((e) => e.code.toUpperCase() == code.toUpperCase());
      if (c.isExpired) return null;
      return c;
    } catch (_) {
      return null;
    }
  }

  List<Coupon> all() => List.unmodifiable(_coupons);
}