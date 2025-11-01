import 'package:doan_cuoiky_webgiay/controllers/auth_controller.dart';
import 'package:doan_cuoiky_webgiay/utils/app_textstyles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ForgotPasswordScreen extends StatelessWidget {
  ForgotPasswordScreen({super.key});

  final TextEditingController _emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              // back button
              IconButton(
                onPressed: () => Get.back(),
                icon: Icon(
                  Icons.arrow_back_ios,
                  color: isDark ? Colors.white : Colors.black,
                ), // Icon
              ), // IconButton
              const SizedBox(height: 40),
              // reset password text
              Text(
                'Đặt lại mật khẩu',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).textTheme.bodyLarge!.color!,
                ),
              ), // Text
              const SizedBox(height: 8),
              Text(
                'Nhập email của bạn để đặt lại mật khẩu',
                style: TextStyle(
                  fontSize: 16,
                  color: isDark ? Colors.grey[400]! : Colors.grey[600]!,
                ),
              ), // Text
              const SizedBox(height: 40),
              // email textfield
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Hãy nhập email';
                  }
                  if (!GetUtils.isEmail(value)) {
                    return 'Hãy nhập đúng định dạng email';
                  }
                  return null;
                },
                style: TextStyle(
                  fontSize: 16,
                  color: Theme.of(context).textTheme.bodyLarge!.color!,
                ),
                decoration: InputDecoration(
                  labelText: 'Email',
                  labelStyle: TextStyle(
                    fontSize: 16,
                    color: isDark
                        ? const Color.fromARGB(255, 100, 142, 233)!
                        : Colors.grey[600]!,
                  ),
                  prefixIcon: Icon(
                    Icons.email_outlined,
                    color: isDark
                        ? const Color.fromARGB(255, 113, 65, 245)!
                        : Colors.grey[600]!,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(
                      color: Theme.of(context).colorScheme.primary,
                      width: 2,
                    ),
                  ),
                ),
              ), // TextFormField
              const SizedBox(height: 24),
              // send reset link button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _handleSendResetLink,
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    'Gửi liên kết đặt lại',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: const Color.fromARGB(255, 99, 111, 223),
                    ),
                  ),
                ),
              ), // SizedBox
            ],
          ), // Column
        ), // SingleChildScrollView
      ), // SafeArea
    ); // Scaffold
  }

  // Handle send reset link
  void _handleSendResetLink() async {
    // Validate email input
    if (_emailController.text.trim().isEmpty) {
      Get.snackbar(
        'Lỗi',
        'Hãy nhập email',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );

      return;
    }

    if (!GetUtils.isEmail(_emailController.text.trim())) {
      Get.snackbar(
        'Lỗi',
        'Hãy nhập đúng định dạng email',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );

      return;
    }

    final AuthController authController = Get.find<AuthController>();

    // Show loading indicator
    Get.dialog(
      const Center(child: CircularProgressIndicator()), // Center
      barrierDismissible: false,
    );

    try {
      final result = await authController.sendPasswordResetEmail(
        email: _emailController.text.trim(),
      );

      // close loading dialog
      Get.back();

      if (result.success) {
        showSuccessDialog(Get.context!);
      } else {
        Get.snackbar(
          'Lỗi',
          result.message,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      // close loading dialog
      Get.back();

      Get.snackbar(
        'Lỗi',
        'Đã xảy ra lỗi không mong muốn. Vui lòng thử lại sau.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  // show success dialog
  void showSuccessDialog(BuildContext context) {
    Get.dialog(
      AlertDialog(
        title: Text(
          'Yêu cầu đặt lại mật khẩu đã được gửi!',
          style: AppTextStyle.h3,
        ),
        content: Text(
          'Vui lòng kiểm tra email của bạn để nhận liên kết đặt lại mật khẩu.',
          style: AppTextStyle.bodyMedium,
        ),
        actions: [
          TextButton(
            onPressed: () {
              Get.back(); // Close dialog
              // Get.back(); // Navigate back to previous screen
            },
            child: Text(
              'OK',
              style: AppTextStyle.bodyMedium.copyWith(color: Colors.black),
            ),
          ),
        ],
      ),
    );
  }
}
