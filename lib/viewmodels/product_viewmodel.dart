import 'package:flutter/material.dart';

import '../models/product.dart';
import '../repositories/product_repository.dart';

class ProductViewModel extends ChangeNotifier {
  final ProductRepository _repository;

  ProductViewModel(this._repository);

  String _selectedCategory = 'All';
  bool _isGrid = true;
  String _searchQuery = '';

  String get selectedCategory => _selectedCategory;
  bool get isGrid => _isGrid;
  String get searchQuery => _searchQuery;

  List<String> get categories => _repository.getCategories();
  List<Product> get products => _repository.getProductsByCategory(_selectedCategory);
  List<Product> get allProducts => _repository.getProducts();
  List<Product> get featuredProducts => _repository.getFeaturedProducts();
  List<Product> get searchResults => _repository.searchProducts(_searchQuery);

  void selectCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void initialiseCategory(String? category) {
    final nextCategory = category ?? 'All';
    if (_selectedCategory == nextCategory) return;
    _selectedCategory = nextCategory;
    notifyListeners();
  }

  void toggleLayout() {
    _isGrid = !_isGrid;
    notifyListeners();
  }

  void search(String query) {
    _searchQuery = query;
    notifyListeners();
  }
}
