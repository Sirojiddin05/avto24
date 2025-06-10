import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';

import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/charging_processes/presentation/widgets/charging_info_card.dart';
import 'package:flutter/material.dart';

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
                  package: AppConstants.packageImage,
                  backgroundColor: context.themedColors.solitudeToSolitudeO4,
                  label: context.localize(NavigatorLocaleKeys.power),
                  value: currentPower,
                  icon: AppConstants.icons.flash,
                  iconColor: context.theme.primaryColor,
                  valueTextStyle: context.textTheme.headlineMedium,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ChargingInfoCard(
                  package: AppConstants.packageImage,
                  backgroundColor: context.themedColors.solitudeToSolitudeO4,
                  label: context.localize(NavigatorLocaleKeys.time_left),
                  value: timeLeft,
                  icon: AppConstants.icons.timerYellow,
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
                  package: AppConstants.packageImage,
                  backgroundColor: context.themedColors.solitudeToSolitudeO4,
                  label: context.localize(NavigatorLocaleKeys.charged),
                  value: charged,
                  icon: AppConstants.icons.batterychargeminimalistic,
                  valueTextStyle: context.textTheme.headlineMedium,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ChargingInfoCard(
                  package: AppConstants.packageImage,
                  backgroundColor: context.themedColors.solitudeToSolitudeO4,
                  label: context.localize(NavigatorLocaleKeys.payed),
                  value: '$paid UZS',
                  icon: AppConstants.icons.checkBill,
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
