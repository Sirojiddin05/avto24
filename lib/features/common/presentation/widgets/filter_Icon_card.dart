import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_custom_tappable_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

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
                  package: AppConstants.packageImage,
                  AppConstants.icons.filterSelected,
                  color: AppColors.white,
                )
              } else ...{
                SvgPicture.asset(
                  package: AppConstants.packageImage,
                  AppConstants.icons.filter,
                )
              },
              const SizedBox(width: 4),
              Text(
                context.localize(NavigatorLocaleKeys.filter),
                style:
                    context.textTheme.headlineSmall!.copyWith(color: isActive ? AppColors.white : AppColors.blueBayoux),
              )
            ],
          ),
        ),
      ),
    );
  }
}
