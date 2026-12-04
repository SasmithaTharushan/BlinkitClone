import 'package:flutter/foundation.dart';

/// Delivery addresses, kept in memory while the app is open.
class AddressBook extends ChangeNotifier {
  final List<String> _all = [];
  String? _selected;

  List<String> get all => List.unmodifiable(_all);
  String? get selected => _selected;

  /// Adds the address (once) and makes it the delivery address.
  void add(String address) {
    final clean = address.trim();
    if (clean.isEmpty) return;
    if (!_all.contains(clean)) _all.add(clean);
    select(clean);
  }

  void select(String address) {
    _selected = address;
    notifyListeners();
  }

  void remove(String address) {
    _all.remove(address);
    if (_selected == address) _selected = _all.isEmpty ? null : _all.first;
    notifyListeners();
  }

  void clear() {
    _all.clear();
    _selected = null;
    notifyListeners();
  }
}

final addressBook = AddressBook();
