import 'package:avto_24_navigator_package/core/config/storage_keys.dart';
import 'package:avto_24_navigator_package/core/services/storage_repository.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/core/util/my_functions.dart';
import 'package:avto_24_navigator_package/features/common/domain/entities/notification_entity.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/single_notification_sheet.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_custom_tappable_button.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/profile_bloc/profile_bloc.dart';

class NotificationItem extends StatelessWidget {
  final NotificationEntity notification;

  const NotificationItem({super.key, required this.notification});

  @override
  Widget build(BuildContext context) {
    return WCustomTappableButton(
      onTap: () {
        showSingleNotificationSheet(context, notification.id);
        context.read<ProfileBloc>().add(DecrementNotificationCount());
      },
      borderRadius: BorderRadius.circular(0),
      rippleColor: context.textTheme.titleLarge!.color!.withOpacity(.15),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 8,
            height: 8,
            margin: const EdgeInsets.fromLTRB(16, 16, 10, 16),
            decoration: ShapeDecoration(
              shape: const OvalBorder(),
              color: notification.isRead ? Colors.transparent : AppColors.dodgerBlue,
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(0, 10, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    notification.title,
                    style: context.textTheme.headlineMedium,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    MyFunctions.getNotificationCreatedTime(
                        StorageRepository.getString(StorageKeys.currentLanguage, defValue: 'ru'),
                        notification.createdAt),
                    style: context.textTheme.titleSmall?.copyWith(fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
