import 'package:doan_cuoiky_webgiay/controllers/navigation_controller.dart';
import 'package:doan_cuoiky_webgiay/controllers/theme_controller.dart';
import 'package:doan_cuoiky_webgiay/view/account_screen.dart';
import 'package:doan_cuoiky_webgiay/view/home_screen.dart';
import 'package:doan_cuoiky_webgiay/view/shopping_screen.dart';
import 'package:doan_cuoiky_webgiay/view/widgets/custom_bottom_navbar.dart';
import 'package:doan_cuoiky_webgiay/view/wishlist_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final NavigationController navigationController =
        Get.find<NavigationController>();
    return GetBuilder<ThemeController>(
      builder: (themeController) => Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        body: AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          child: Obx(
            () => IndexedStack(
              key: ValueKey(navigationController.currentIndex.value),
              index: navigationController.currentIndex.value,
              children: const [
                HomeScreen(),
                ShoppingScreen(),
                WishlistScreen(),
                AccountScreen(),
              ],
            ), // IndexedStack
          ), // Obx
        ), // AnimatedSwitcher
        bottomNavigationBar: const CustomBottomNavbar(),
      ), // Scaffold
    ); // GetBuilder
  }
}
