import '../models/product.dart';

class MockApi {
  static List<Product> featured() => [
    Product(
      id: '1',
      title: 'لاتيه بالفانيلا',
      subtitle: 'قهوة ناعمة وغنية بالنكهة',
      price: 18,
      imageUrl: 'https://images.unsplash.com/photo-1511920170033-f8396924c348?w=600',
    ),
    Product(
      id: '2',
      title: 'اسبريسو',
      subtitle: 'جرعة قوية لمحبي الكافيين',
      price: 10,
      imageUrl: 'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?w=600',
    ),
    Product(
      id: '3',
      title: 'كابتشينو',
      subtitle: 'رغوة كريمية بطعم متوازن',
      price: 16,
      imageUrl: 'https://images.unsplash.com/photo-1529070538774-1843cb3265df?w=600',
    ),
  ];
}