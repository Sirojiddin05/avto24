import 'package:flutter/material.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';

class NotificationBadge extends StatelessWidget {
  const NotificationBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 23,
      child: Container(
        height: 6,
        width: 6,
        decoration: BoxDecoration(
          color: AppColors.amaranth,
          shape: BoxShape.circle,
          border: Border.all(
            color: AppColors.white,
            width: 1,
          ),
        ),
      ),
    );
  }
}
