import 'package:doan_cuoiky_webgiay/features/privacy%20policy/screens/privacy_policy_screen.dart';
import 'package:doan_cuoiky_webgiay/utils/app_textstyles.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';

class TermsOfServiceScreen extends StatelessWidget {
  const TermsOfServiceScreen({super.key});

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
          'Điều khoản dịch vụ',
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
          children: const [
            InfoSection(
              title: '1. Chấp nhận điều khoản',
              content:
                  'Bằng việc truy cập hoặc sử dụng dịch vụ của chúng tôi, bạn đồng ý tuân thủ các điều khoản này. Nếu bạn không đồng ý, vui lòng không tiếp tục sử dụng dịch vụ.',
            ),
            InfoSection(
              title: '2. Trách nhiệm của người dùng',
              content:
                  'Người dùng có trách nhiệm bảo mật thông tin tài khoản của mình và chịu trách nhiệm cho mọi hoạt động diễn ra trong tài khoản đó.',
            ),
            InfoSection(
              title: '3. Hành vi bị cấm',
              content:
                  'Người dùng cam kết không thực hiện bất kỳ hành vi nào gây ảnh hưởng hoặc thiệt hại cho hệ thống hoặc người dùng khác, bao gồm nhưng không giới hạn ở việc gửi thư rác, tấn công mạng hoặc phát tán phần mềm độc hại.',
            ),
            InfoSection(
              title: '4. Chấm dứt dịch vụ',
              content:
                  'Chúng tôi có quyền tạm ngừng hoặc chấm dứt tài khoản người dùng mà không cần thông báo trước nếu phát hiện vi phạm các điều khoản này.',
            ),
            InfoSection(
              title: '5. Thay đổi điều khoản',
              content:
                  'Chúng tôi có thể cập nhật các điều khoản này theo thời gian. Việc bạn tiếp tục sử dụng dịch vụ sau khi điều khoản được cập nhật đồng nghĩa với việc bạn chấp nhận các thay đổi đó.',
            ),
          ],
        ),
      ),
    );
  }
}
