import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:avto_24_navigator_package/core/config/app_icons.dart';
import 'package:avto_24_navigator_package/core/config/storage_keys.dart';
import 'package:avto_24_navigator_package/core/services/storage_repository.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/core/util/my_functions.dart';
import 'package:avto_24_navigator_package/features/charging_processes/presentation/widgets/charging_info_card.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';

class GridInfoCardsWidget extends StatelessWidget {
  final String currentPower;
  final String timeLeft;
  final String charged;
  final String paid;

  const GridInfoCardsWidget({
    super.key,
    required this.currentPower,
    required this.timeLeft,
    required this.charged,
    required this.paid,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: ChargingInfoCard(
                  backgroundColor: context.themedColors.solitudeToSolitudeO4,
                  label: context.localize(NavigatorLocaleKeys.power),
                  value: currentPower,
                  icon: AppIcons.flash,
                  iconColor: context.theme.primaryColor,
                  valueTextStyle: context.textTheme.headlineMedium,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ChargingInfoCard(
                  backgroundColor: context.themedColors.solitudeToSolitudeO4,
                  label: context.localize(NavigatorLocaleKeys.time_left),
                  value: timeLeft,
                  icon: AppIcons.timerYellow,
                  valueTextStyle: context.textTheme.headlineMedium,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: ChargingInfoCard(
                  backgroundColor: context.themedColors.solitudeToSolitudeO4,
                  label: context.localize(NavigatorLocaleKeys.charged),
                  value: charged,
                  icon: AppIcons.batteryChargeMinimalistic,
                  valueTextStyle: context.textTheme.headlineMedium,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ChargingInfoCard(
                  backgroundColor: context.themedColors.solitudeToSolitudeO4,
                  label: context.localize(NavigatorLocaleKeys.payed),
                  value: '$paid UZS',
                  icon: AppIcons.billCheck,
                  valueTextStyle: context.textTheme.headlineMedium,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
