import 'package:flutter/material.dart';
import 'package:smart_ypac/app/data/models/notification_model.dart';
import 'package:smart_ypac/app/services/notification_navigator.dart';
import 'package:smart_ypac/app/utils/date_utils.dart';

import '../themes/colors_theme.dart';

class ItemNotificationWidget extends StatelessWidget {
  final NotificationModel notification;
  final Function() onTap;
  const ItemNotificationWidget({
    super.key,
    required this.notification,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final unread = !notification.isRead;
    final (icon, color) = _iconFor(notification.type);

    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 15),
        decoration: BoxDecoration(
          color: unread
              ? ColorsTheme.primaryColor.withValues(alpha: 0.05)
              : Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            width: 1,
            color: unread
                ? ColorsTheme.primaryColor
                : const Color.fromRGBO(225, 227, 232, 1),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Text(
                          notification.title ?? '',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: ColorsTheme.primaryTextColor,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      if (unread) ...[
                        const SizedBox(width: 8),
                        Container(
                          height: 10,
                          width: 10,
                          decoration: BoxDecoration(
                            color: ColorsTheme.primaryColor,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 5),
                  Text(
                    notification.body ?? '',
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: ColorsTheme.secundaryTextColor,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    DateTimeUtils.timeAgo(notification.createdAt),
                    style: TextStyle(
                      color: ColorsTheme.primaryLabelTextColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  (IconData, Color) _iconFor(String? type) {
    switch (type) {
      case NotificationTypes.tagihanBaru:
        return (Icons.receipt_long, ColorsTheme.primaryColor);
      case NotificationTypes.pembayaranSuccess:
        return (Icons.check_circle, ColorsTheme.successColor);
      case NotificationTypes.pembayaranExpired:
        return (Icons.access_time_filled, ColorsTheme.secundaryTextColor);
      case NotificationTypes.pembayaranFailed:
      case NotificationTypes.pembayaranCancelled:
        return (Icons.cancel, ColorsTheme.dangerColor);
      default:
        return (Icons.notifications, ColorsTheme.primaryColor);
    }
  }
}
