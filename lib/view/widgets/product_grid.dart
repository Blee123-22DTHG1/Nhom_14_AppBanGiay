import 'package:doan_cuoiky_webgiay/controllers/product_controller.dart';
import 'package:doan_cuoiky_webgiay/view/widgets/product_card.dart';
import 'package:flutter/material.dart';
import 'package:doan_cuoiky_webgiay/view/product_details_screen.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';

class ProductGrid extends StatelessWidget {
  const ProductGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProductController>(
      builder: (productController) {
        if (productController.isLoading) {
          return const Center(child: CircularProgressIndicator()); // // Center
        }

        if (productController.hasError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.error_outline,
                  size: 64,
                  color: Colors.grey[400],
                ), // Icon
                const SizedBox(height: 16),
                Text(
                  productController.errorMessage,
                  style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                  textAlign: TextAlign.center,
                ), // Text
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    productController.refreshProducts();
                  },
                  child: const Text('Thử lại'),
                ), // ElevatedButton
              ],
            ), // Column
          ); // Center
        }

        final displayProducts = productController.getDisplayProducts();

        if (displayProducts.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.shopping_bag_outlined,
                  size: 64,
                  color: Colors.grey[400],
                ), // Icon
                const SizedBox(height: 16),
                Text(
                  'Không có sản phẩm nào',
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 16,
                  ), // TextStyle
                ), // Text
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => productController.refreshProducts(),
                  child: const Text('Thử lại'),
                ),
              ],
            ), // Column
          ); // Center
        }

        return GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 0.75,
          ),
          itemCount: displayProducts.length,
          itemBuilder: (context, index) {
            final product = displayProducts[index];
            return GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProductDetalsScreen(product: product),
                ),
              ),
              child: ProductCard(product: product),
            );
          },
        );
      },
    );
  }
}
