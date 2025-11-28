import 'package:flutter/foundation.dart';

class Produk {
  final String nama;
  Produk(this.nama);
}

class ModelKeranjang extends ChangeNotifier {
  final List<Produk> _items = [];

  List<Produk> get items => _items;
  int get totalItems => _items.length;

  void add(Produk produk) {
    _items.add(produk);
    notifyListeners();
  }

  void remove(Produk produk) {
    _items.remove(produk);
    notifyListeners();
  }
}
