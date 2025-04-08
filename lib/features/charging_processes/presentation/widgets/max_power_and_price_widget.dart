import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:avto_24_navigator_package/core/config/app_icons.dart';
import 'package:avto_24_navigator_package/features/charging_processes/presentation/widgets/charging_info_card.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';

class MaxPowerAndPriceWidget extends StatelessWidget {
  final String maxPower;
  final String price;

  const MaxPowerAndPriceWidget({
    super.key,
    required this.maxPower,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: ChargingInfoCard(
              label: context.localize(NavigatorLocaleKeys.max_power),
              value: '$maxPower ${context.localize(NavigatorLocaleKeys.kW)}',
              icon: AppIcons.flash,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ChargingInfoCard(
              label: context.localize(NavigatorLocaleKeys.price),
              value: getPrice(context),
              icon: AppIcons.tagPrice,
            ),
          ),
        ],
      ),
    );
  }

  String getPrice(BuildContext context) {
    if (price == "-") {
      return price;
    }
    return "$price ${context.localize(NavigatorLocaleKeys.sum)}/${context.localize(NavigatorLocaleKeys.kW)}'";
  }
// String get getPrice {
//   if (price == '-') {
//     return price;
//   }
//   return '$price ${LocaleKeys.sum.tr()}/${LocaleKeys.kW.tr()}';
// }
}
