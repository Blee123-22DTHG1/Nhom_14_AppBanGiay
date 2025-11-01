import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:doan_cuoiky_webgiay/utils/app_textstyles.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final screenSize = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(
            Icons.arrow_back_ios,
            color: isDark ? Colors.white : Colors.black,
          ),
        ),
        title: Text(
          'Chính sách bảo mật',
          style: AppTextStyle.withColor(
            AppTextStyle.h3,
            isDark ? Colors.white : Colors.black,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(screenSize.width * 0.05),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const InfoSection(
              title: '1. Thông tin chúng tôi thu thập',
              content:
                  'Chúng tôi thu thập thông tin bạn cung cấp trực tiếp cho chúng tôi, bao gồm họ tên, địa chỉ email và thông tin giao hàng.',
            ),
            const InfoSection(
              title: '2. Cách chúng tôi sử dụng thông tin',
              content:
                  'Chúng tôi sử dụng thông tin thu thập được để cung cấp, duy trì và cải thiện dịch vụ; xử lý giao dịch và nâng cao trải nghiệm của người dùng.',
            ),
            const InfoSection(
              title: '3. Chia sẻ thông tin',
              content:
                  'Chúng tôi không chia sẻ thông tin cá nhân của bạn với bên thứ ba, trừ khi được yêu cầu bởi pháp luật hoặc cần thiết để thực hiện dịch vụ (ví dụ: đơn vị vận chuyển, thanh toán).',
            ),
            const InfoSection(
              title: '4. Bảo mật dữ liệu',
              content:
                  'Chúng tôi áp dụng các biện pháp kỹ thuật và tổ chức phù hợp để bảo vệ dữ liệu cá nhân của bạn khỏi truy cập hoặc sử dụng trái phép.',
            ),
            const InfoSection(
              title: '5. Quyền của bạn',
              content:
                  'Bạn có quyền truy cập, chỉnh sửa hoặc xóa thông tin cá nhân của mình. Vui lòng liên hệ với chúng tôi nếu bạn muốn thực hiện các quyền này.',
            ),
            const InfoSection(
              title: '6. Chính sách Cookie',
              content:
                  'Trang web của chúng tôi sử dụng cookie để cải thiện trải nghiệm người dùng. Bạn có thể tắt cookie trong cài đặt trình duyệt bất kỳ lúc nào.',
            ),
            const SizedBox(height: 24),
            Text(
              'Cập nhật lần cuối: 1 tháng 1 năm 2025',
              style: AppTextStyle.withColor(
                AppTextStyle.bodySmall,
                isDark ? Colors.grey[400]! : Colors.grey[600]!,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class InfoSection extends StatelessWidget {
  final String title;
  final String content;

  const InfoSection({super.key, required this.title, required this.content});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTextStyle.withColor(
              AppTextStyle.h3,
              isDark ? Colors.white : Colors.black,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            content,
            style: AppTextStyle.withColor(
              AppTextStyle.bodySmall,
              isDark ? Colors.grey[300]! : Colors.grey[700]!,
            ),
          ),
        ],
      ),
    );
  }
}
