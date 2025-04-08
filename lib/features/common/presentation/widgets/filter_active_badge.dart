import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/filter_count_badge.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';

class FilterActiveBadge extends StatelessWidget {
  final int count;

  const FilterActiveBadge({super.key, required this.count});

  @override
  Widget build(BuildContext context) {
    final countText = count > 0 ? ' $count' : '';
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 6),
      decoration: BoxDecoration(
        color: AppColors.limeGreen,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            context.localize(NavigatorLocaleKeys.filter_is_active),
            style: context.textTheme.labelLarge,
          ),
          if (count > 0) ...{
            Container(
              margin: const EdgeInsets.only(left: 2),
              padding: const EdgeInsets.symmetric(vertical: 1, horizontal: 4),
              decoration: const BoxDecoration(
                color: AppColors.white,
                shape: BoxShape.circle,
              ),
              child: Text(
                '$count',
                style: context.theme.textTheme.labelLarge?.copyWith(color: AppColors.limeGreen),
              ),
            )
          }
        ],
      ),
    );
  }
}
