import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/app_routes.dart';
import '../../viewmodels/product_viewmodel.dart';
import '../../viewmodels/wishlist_viewmodel.dart';
import '../widgets/empty_state.dart';
import '../widgets/product_card.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final wish = context.watch<WishlistViewModel>();
    final products = context.watch<ProductViewModel>().allProducts.where((p) => wish.ids.contains(p.id)).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Wishlist')),
      body: products.isEmpty
          ? EmptyState(title: 'No favorite items', subtitle: 'Tap the heart icon on products to save them here.', icon: Icons.favorite_border, onAction: () => Navigator.pushNamed(context, AppRoutes.products))
          : GridView.builder(
              padding: const EdgeInsets.all(18),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: .68, crossAxisSpacing: 12, mainAxisSpacing: 12),
              itemCount: products.length,
              itemBuilder: (_, i) => ProductCard(product: products[i]),
            ),
    );
  }
}
