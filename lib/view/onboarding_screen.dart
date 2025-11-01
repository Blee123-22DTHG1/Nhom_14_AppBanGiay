import 'package:doan_cuoiky_webgiay/utils/app_textstyles.dart';
import 'package:flutter/material.dart';
import 'package:doan_cuoiky_webgiay/view/signin_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingItem> _items = [
    OnboardingItem(
      description:
          'Khám phá xu hướng thời trang mới nhất và tìm phong cách riêng của bạn',
      title: 'Xu hướng mới nhất',
      image: 'assets/images/intro.png',
    ),
    OnboardingItem(
      description:
          'Mua sắm sản phẩm chất lượng cao từ các thương hiệu hàng đầu',
      title: 'Sản phẩm chất lượng',
      image: 'assets/images/intro1.png',
    ),
    OnboardingItem(
      description: 'Trải nghiệm mua sắm an toàn và đơn giản trong tầm tay',
      title: 'Mua sắm dễ dàng',
      image: 'assets/images/intro2.png',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: _items.length,
            onPageChanged: (index) {
              setState(() {
                _currentPage = index;
              });
            },
            itemBuilder: (context, index) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    _items[index].image,
                    height: MediaQuery.of(context).size.height * 0.4,
                  ),

                  const SizedBox(height: 40),
                  Text(
                    _items[index]
                        .title, // Tôi sửa từ .image (trong hình) thành .title để hiển thị tiêu đề
                    textAlign: TextAlign.center,
                    style: AppTextStyle.h1.copyWith(
                      color: Theme.of(context).textTheme.bodyLarge!.color,
                    ), // // Text
                  ),
                  const SizedBox(height: 16),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 32),
                    child: Text(
                      _items[index].description,
                      textAlign: TextAlign.center,
                      style: AppTextStyle.withColor(
                        AppTextStyle.bodyLarge,
                        isDark ? Colors.grey[400]! : Colors.grey[600]!,
                      ),
                    ),
                  ), // // Text
                ],
              ); // // Column
            },
          ),
          Positioned(
            bottom: 80,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _items.length,
                (index) => AnimatedContainer(
                  duration: Duration(milliseconds: 300),
                  margin: EdgeInsets.symmetric(horizontal: 4),
                  height: 8,
                  width: _currentPage == index ? 24 : 8,
                  decoration: BoxDecoration(
                    color: _currentPage == index
                        ? Theme.of(context).primaryColor
                        : (isDark ? Colors.grey[700]! : Colors.grey[300]!),
                    borderRadius: BorderRadius.circular(4),
                  ), // // BoxDecoration
                ), // // AnimatedContainer
              ), // // List.generate
            ), // // Row
          ),
          Positioned(
            bottom: 16,
            left: 16,
            right: 16,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                  onPressed: () {},
                  child: Text(
                    "Bỏ qua",
                    style: AppTextStyle.withColor(
                      AppTextStyle.buttonMedium,
                      isDark ? Colors.grey[400]! : Colors.grey[600]!,
                    ),
                  ), // // Text
                ), // // TextButton
                ElevatedButton(
                  onPressed: () {
                    if (_currentPage < _items.length - 1) {
                      _pageController.nextPage(
                        duration: Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    } else {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => SignInScreen()),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).primaryColor,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 16,
                    ), // // EdgeInsets.symmetric
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ), // // RoundedRectangleBorder
                  ),
                  child: Text(
                    _currentPage < _items.length - 1 ? 'Tiếp tục' : "Bắt đầu",
                    style: AppTextStyle.withColor(
                      AppTextStyle.buttonMedium,
                      Colors.white,
                    ),
                  ),
                ), // // Text// // ElevatedButton
              ],
            ), // // Row
          ), // // Positioned
        ],
      ), // // Stack
    ); // // Scaffold
  }
}

class OnboardingItem {
  final String image;
  final String title;
  final String description;
  OnboardingItem({
    required this.image,
    required this.title,
    required this.description,
  });
}
