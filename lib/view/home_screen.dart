import 'package:doan_cuoiky_webgiay/controllers/auth_controller.dart';
import 'package:doan_cuoiky_webgiay/features/notifications/view/notifications_screen.dart';
import 'package:doan_cuoiky_webgiay/view/all_products_screen.dart';
import 'package:doan_cuoiky_webgiay/view/cart_screen.dart';
import 'package:doan_cuoiky_webgiay/view/widgets/category_chips.dart';
import 'package:doan_cuoiky_webgiay/view/widgets/custom_seatch_bar.dart';
import 'package:doan_cuoiky_webgiay/view/widgets/product_grid.dart';
import 'package:doan_cuoiky_webgiay/view/widgets/sale_banner.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // header section
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 24,
                    backgroundImage: AssetImage('assets/images/avatar.png'),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    flex: 2,
                    child: GetX<AuthController>(
                      builder: (authController) => Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Hello ${authController.userName?.split(' ').first ?? 'User'}',
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.grey,
                            ),
                          ),
                          const Text(
                            'Chào buổn sáng!',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const Spacer(),
                  // notification icon
                  IconButton(
                    onPressed: () => Get.to(() => NotificationsScreen()),
                    icon: const Icon(
                      Icons.notifications_outlined,
                      size: 28,
                      color: Colors.grey,
                    ),
                  ),
                  // cart button
                  IconButton(
                    onPressed: () => Get.to(() => const CartScreen()),
                    icon: const Icon(
                      Icons.shopping_cart_outlined,
                      size: 28,
                      color: Colors.grey,
                    ),
                  ),
                  // theme button
                  IconButton(
                    onPressed: () {
                      // toggle theme
                      if (Theme.of(context).brightness == Brightness.dark) {
                        // chuyển sang light theme
                        Get.changeThemeMode(ThemeMode.light);
                      } else {
                        // chuyển sang dark theme
                        Get.changeThemeMode(ThemeMode.dark);
                      }
                    },
                    icon: Icon(
                      Theme.of(context).brightness == Brightness.dark
                          ? Icons.wb_sunny_outlined
                          : Icons.nightlight_round,
                      size: 28,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ), // Padding
            //search bar
            const CustomSeatchBar(),
            // category chips
            const CategoryChips(),
            // sales banner
            const SaleBanner(),
            // popular products
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Sản phẩm phổ biến',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  GestureDetector(
                    onTap: () {
                      // Điều hướng sang trang tất cả sản phẩm
                      Get.to(() => const AllProductsScreen());
                      // Hoặc nếu không dùng GetX:
                      // Navigator.push(context, MaterialPageRoute(
                      //   builder: (_) => const AllProductsScreen(),
                      // ));
                    },
                    child: const Text(
                      'Xem tất cả',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // product grid
            const Expanded(child: ProductGrid()),
          ],
        ), // Column
      ), // SafeArea
    ); // Scaffold
  }
}
