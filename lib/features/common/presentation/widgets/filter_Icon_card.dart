import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/config/app_icons.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_custom_tappable_button.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';

class FilterIconCard extends StatelessWidget {
  final bool isActive;
  final Function() onTap;

  const FilterIconCard({super.key, required this.isActive, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(4),
      child: WCustomTappableButton(
        rippleColor: isActive ? AppColors.white.withAlpha(20) : context.themedColors.cyprusToWhite.withAlpha(20),
        onTap: onTap,
        borderRadius: BorderRadius.circular(7),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          // margin: const EdgeInsets.all(4),
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(7),
            color: isActive ? AppColors.dodgerBlue : null,
          ),
          child: Row(
            children: [
              if (isActive) ...{
                SvgPicture.asset(
                  AppIcons.filterSelected,
                  color: AppColors.white,
                )
              } else ...{
                SvgPicture.asset(AppIcons.filter)
              },
              const SizedBox(width: 4),
              Text(
                context.localize(NavigatorLocaleKeys.filter),
                style: context.textTheme.headlineSmall!.copyWith(color: isActive ? AppColors.white : AppColors.blueBayoux),
              )
            ],
          ),
        ),
      ),
    );
  }
}
