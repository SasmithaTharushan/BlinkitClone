import 'package:flutter/foundation.dart';

class Product {
  const Product({required this.id, required this.name, required this.price, required this.image});

  final String id;
  final String name;

  /// Demo price in rupees.
  final int price;
  final String image;
}

const bestsellers = [
  Product(id: 'milk', name: 'Milk', price: 33, image: 'milk.png'),
  Product(id: 'potato', name: 'Potatoes', price: 30, image: 'potato.png'),
  Product(id: 'tomato', name: 'Tomatoes', price: 25, image: 'tomato.png'),
];

const festiveProducts = [
  Product(id: 'oudh-candle', name: 'Golden Glass\n Wooden Lid Candle (Oudh)', price: 79, image: 'image 54.png'),
  Product(id: 'gulab-jamun', name: 'Royal Gulab Jamun\n By Bikano', price: 79, image: 'image 57.png'),
  Product(id: 'glass-candle', name: 'Golden Glass\n Candle', price: 79, image: 'image 63.png'),
];

/// The shopping cart, kept in memory while the app is open.
class Cart extends ChangeNotifier {
  final Map<Product, int> _items = {};

  Map<Product, int> get items => Map.unmodifiable(_items);
  bool get isEmpty => _items.isEmpty;
  int quantityOf(Product p) => _items[p] ?? 0;
  int get total => _items.entries.fold(0, (sum, e) => sum + e.key.price * e.value);

  void add(Product p) {
    _items[p] = quantityOf(p) + 1;
    notifyListeners();
  }

  void remove(Product p) {
    final left = quantityOf(p) - 1;
    if (left > 0) {
      _items[p] = left;
    } else {
      _items.remove(p);
    }
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}

final cart = Cart();
