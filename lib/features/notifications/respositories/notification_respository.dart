import 'package:doan_cuoiky_webgiay/features/notifications/models/notification_type.dart';

class NotificationRepository {
  List<NotificationItem> getNotifications() {
    return const [
      NotificationItem(
        title: 'Đơn hàng đã được xác nhận',
        message:
            'Đơn hàng #123456 của bạn đã được xác nhận và đang được xử lý.',
        time: '2 phút trước',
        type: NotificationType.promo,
        isRead: true,
      ),
      NotificationItem(
        title: 'Ưu đãi đặc biệt!',
        message: 'Giảm 20% cho tất cả các loại giày vào cuối tuần này!',
        time: '1 giờ trước',
        type: NotificationType.promo,
        isRead: true,
      ),
      NotificationItem(
        title: 'Đang giao hàng',
        message: 'Đơn hàng #123456 của bạn đang được giao.',
        time: '3 giờ trước',
        type: NotificationType.delivery,
        isRead: true,
      ),
      NotificationItem(
        title: 'Thanh toán thành công',
        message: 'Thanh toán cho đơn hàng #43232 đã thành công.',
        time: '2 phút trước',
        type: NotificationType.payment,
        isRead: true,
      ),
    ];
  }
}
