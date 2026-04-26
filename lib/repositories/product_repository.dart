import '../data/demo_data.dart';
import '../models/product.dart';

class ProductRepository {
  const ProductRepository();

  List<Product> getProducts() => List.unmodifiable(DemoData.products);

  List<String> getCategories() => List.unmodifiable(DemoData.categories);

  List<Product> getProductsByCategory(String category) {
    if (category == 'All') return getProducts();
    return DemoData.products.where((product) => product.category == category).toList(growable: false);
  }

  List<Product> searchProducts(String query) {
    final value = query.trim().toLowerCase();
    if (value.isEmpty) return getProducts();
    return DemoData.products
        .where((product) =>
            product.name.toLowerCase().contains(value) ||
            product.category.toLowerCase().contains(value) ||
            product.description.toLowerCase().contains(value))
        .toList(growable: false);
  }

  List<Product> getFeaturedProducts() => [
        DemoData.products[1],
        DemoData.products[6],
        DemoData.products[0],
        DemoData.products[3],
      ];
}
