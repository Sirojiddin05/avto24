import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';

import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/presentation/widgets/location_single_card_wrapper.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_custom_tappable_button.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/facilities_entity.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class FuelFacilitiesCard extends StatelessWidget {
  final List<FacilitiesEntity> facilities;
  final VoidCallback onAll;

  const FuelFacilitiesCard({super.key, required this.facilities, required this.onAll});

  @override
  Widget build(BuildContext context) {
    return LocationSingleCardWrapper(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 16, left: 16),
                  child: Text(
                    context.localize(NavigatorLocaleKeys.facilities),
                    style: context.textTheme.headlineLarge,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 8, 8, 6),
                child: WCustomTappableButton(
                  onTap: onAll,
                  borderRadius: BorderRadius.circular(16),
                  rippleColor: context.themedColors.cyprusToWhite.withAlpha(15),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(8, 8, 8, 6),
                    child: Row(
                      children: [
                        Text(
                          context.localize(NavigatorLocaleKeys.all),
                          style: context.textTheme.headlineSmall!.copyWith(
                            color: AppColors.shuttleGrey,
                          ),
                        ),
                        const SizedBox(width: 4),
                        SvgPicture.asset(
                          AppConstants.icons.chevronRightGrey,
                          width: 16,
                          height: 16,
                          package: AppConstants.packageImage,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            // width: double.infinity,
            child: Wrap(
              spacing: 6,
              runSpacing: 6,
              alignment: WrapAlignment.start,
              crossAxisAlignment: WrapCrossAlignment.start,
              runAlignment: WrapAlignment.start,
              children: List.generate(
                facilities.length > 8 ? 9 : facilities.length,
                (index) {
                  if (facilities.length > 8 && index == 8) {
                    return WCustomTappableButton(
                      onTap: onAll,
                      borderRadius: BorderRadius.circular(41),
                      rippleColor: AppColors.white.withAlpha(30),
                      child: Container(
                        padding: const EdgeInsets.fromLTRB(6, 6, 12, 6),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(41),
                          color: AppColors.dodgerBlue,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SvgPicture.asset(
                              package: AppConstants.packageImage,
                              AppConstants.icons.plusWhite,
                              width: 16,
                              height: 16,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              "${context.localize(NavigatorLocaleKeys.yet)} ${facilities.length - 8}",
                              style: context.textTheme.titleSmall!.copyWith(
                                fontSize: 12,
                                color: AppColors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }
                  return Container(
                    padding: const EdgeInsets.fromLTRB(6, 6, 12, 6),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(41),
                      color: AppColors.solitude2,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (facilities[index].icon.isNotEmpty && facilities[index].icon.contains("https")) ...{
                          if (facilities[index].icon.contains("svg")) ...{
                            SvgPicture.network(facilities[index].icon, width: 16, height: 16),
                          } else ...{
                            Image.network(facilities[index].icon, width: 16, height: 16)
                          },
                          const SizedBox(width: 4),
                        } else ...{
                          SvgPicture.asset(
                            package: AppConstants.packageImage,
                            AppConstants.icons.iconPlaceholder,
                            width: 16,
                            height: 16,
                          ),
                        },
                        Text(
                          facilities[index].title,
                          style: context.textTheme.titleSmall!.copyWith(
                            fontSize: 12,
                            color: AppColors.cyprus,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
