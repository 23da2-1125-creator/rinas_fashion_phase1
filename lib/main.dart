import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/app_routes.dart';
import 'core/app_theme.dart';
import 'models/product.dart';
import 'repositories/product_repository.dart';
import 'viewmodels/auth_viewmodel.dart';
import 'viewmodels/cart_viewmodel.dart';
import 'viewmodels/checkout_viewmodel.dart';
import 'viewmodels/onboarding_viewmodel.dart';
import 'viewmodels/product_viewmodel.dart';
import 'viewmodels/wishlist_viewmodel.dart';
import 'views/screens/cart_screen.dart';
import 'views/screens/checkout_screen.dart';
import 'views/screens/home_screen.dart';
import 'views/screens/login_screen.dart';
import 'views/screens/main_shell.dart';
import 'views/screens/onboarding_screen.dart';
import 'views/screens/order_success_screen.dart';
import 'views/screens/product_detail_screen.dart';
import 'views/screens/product_listing_screen.dart';
import 'views/screens/register_screen.dart';
import 'views/screens/search_screen.dart';
import 'views/screens/splash_screen.dart';
import 'views/screens/wishlist_screen.dart';

void main() {
  runApp(const RinasFashionApp());
}

class RinasFashionApp extends StatelessWidget {
  const RinasFashionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider(create: (_) => const ProductRepository()),
        ChangeNotifierProvider(create: (_) => CartViewModel()),
        ChangeNotifierProvider(create: (_) => WishlistViewModel()),
        ChangeNotifierProvider(create: (context) => ProductViewModel(context.read<ProductRepository>())),
        ChangeNotifierProvider(create: (_) => CheckoutViewModel()),
        ChangeNotifierProvider(create: (_) => AuthViewModel()),
        ChangeNotifierProvider(create: (_) => OnboardingViewModel()),
      ],
      child: MaterialApp(
        title: 'Rinas Fashion',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme(),
        initialRoute: AppRoutes.splash,
        onGenerateRoute: (settings) {
          switch (settings.name) {
            case AppRoutes.splash:
              return MaterialPageRoute(builder: (_) => const SplashScreen());
            case AppRoutes.onboarding:
              return MaterialPageRoute(
                  builder: (_) => const OnboardingScreen());
            case AppRoutes.login:
              return MaterialPageRoute(builder: (_) => const LoginScreen());
            case AppRoutes.register:
              return MaterialPageRoute(builder: (_) => const RegisterScreen());
            case AppRoutes.main:
              return MaterialPageRoute(builder: (_) => const MainShell());
            case AppRoutes.products:
              final category = settings.arguments as String?;
              return MaterialPageRoute(
                  builder: (_) =>
                      ProductListingScreen(initialCategory: category));
            case AppRoutes.productDetails:
              return MaterialPageRoute(
                  builder: (_) => ProductDetailScreen(
                      product: settings.arguments as Product));
            case AppRoutes.cart:
              return MaterialPageRoute(builder: (_) => const CartScreen());
            case AppRoutes.checkout:
              return MaterialPageRoute(builder: (_) => const CheckoutScreen());
            case AppRoutes.success:
              return MaterialPageRoute(
                  builder: (_) => const OrderSuccessScreen());
            case AppRoutes.search:
              return MaterialPageRoute(builder: (_) => const SearchScreen());
            case AppRoutes.wishlist:
              return MaterialPageRoute(builder: (_) => const WishlistScreen());
          }
          return MaterialPageRoute(builder: (_) => const HomeScreen());
        },
      ),
    );
  }
}
