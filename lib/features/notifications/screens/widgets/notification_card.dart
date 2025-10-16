import 'package:Homely/core/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../../../core/helper/date_time_format.dart';
import '../../data/notification_model.dart';

class NotificationCard extends StatefulWidget {
  final NotificationModel notification;
  final int index;

  const NotificationCard({
    required this.notification,
    required this.index,
    super.key,
  });

  @override
  State<NotificationCard> createState() => _NotificationCardState();
}

class _NotificationCardState extends State<NotificationCard>
    with SingleTickerProviderStateMixin {
  bool startAnimation = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() => startAnimation = true);
    });
  }

  Color _getNotificationColor() {
    switch (widget.notification.type) {
      case NotificationType.orderPaid:
        return AppColors.kAccent;
      case NotificationType.orderBooked:
        return AppColors.kPrimary.withOpacity(0.2);
      case NotificationType.orderDone:
        return AppColors.kAccent.withOpacity(0.3);
      case NotificationType.orderTime:
        return AppColors.kSecondary.withOpacity(0.3);
      default:
        return AppColors.kAccent7;
    }
  }

  String _getNotificationIcon() {
    switch (widget.notification.type) {
      case NotificationType.orderPaid:
        return AppAssets.kPaid;
      case NotificationType.orderBooked:
        return AppAssets.kBooked;
      case NotificationType.orderDone:
        return AppAssets.kOrderDone;
      case NotificationType.orderTime:
        return AppAssets.kBookedService;
      default:
        return AppAssets.kOrderCancel;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final color = _getNotificationColor();

    return AnimatedOpacity(
      duration: Duration(milliseconds: 300 + widget.index * 150),
      opacity: startAnimation ? 1.0 : 0.0,
      curve: Curves.easeInOut,
      child: AnimatedContainer(
        duration: Duration(milliseconds: 400 + widget.index * 100),
        curve: Curves.easeOutCubic,
        transform: Matrix4.translationValues(startAnimation ? 0 : Get.width, 0, 0),
        margin: EdgeInsets.symmetric(vertical: 8.h, horizontal: 12.w),
        padding: EdgeInsets.all(14.w),
        decoration: BoxDecoration(
          color: isDark ? AppColors.kDarkSurfaceColor : AppColors.kWhite,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            if (!isDark)
              BoxShadow(
                color: AppColors.kPrimary.withOpacity(0.08),
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 55.h,
              width: 55.w,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: color.withOpacity(0.15),
              ),
              child: SvgPicture.asset(
                _getNotificationIcon(),
                color: color,
                width: 26.w,
              ),
            ),
            SizedBox(width: 14.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title and message
                  RichText(
                    text: TextSpan(
                      text: widget.notification.notificationAbout,
                      style: AppTypography.kMedium16.copyWith(
                        color: isDark ? AppColors.kWhite : AppColors.kPrimary,
                      ),
                      children: [
                        TextSpan(
                          text: widget.notification.notificationMessage,
                          style: AppTypography.kMedium16.copyWith(
                            color: isDark
                                ? AppColors.kNeutral
                                : AppColors.kGrey.withOpacity(0.9),
                          ),
                        ),
                        TextSpan(
                          text: widget.notification.notificationInfo,
                          style: AppTypography.kMedium16.copyWith(
                            color: isDark
                                ? AppColors.kAccent
                                : AppColors.kAccent,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 6.h),

                  // Timestamp
                  Text(
                    CustomDateTimeFormat.notificationDateFormat(
                      widget.notification.notificationTime,
                    ),
                    style: AppTypography.kLight14.copyWith(
                      color: isDark
                          ? AppColors.kNeutral
                          : AppColors.kNeutral04.withOpacity(0.8),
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
}
