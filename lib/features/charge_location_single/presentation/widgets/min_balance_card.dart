import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/presentation/widgets/location_single_card_wrapper.dart';
import 'package:flutter/material.dart';

class MinBalanceCard extends StatelessWidget {
  final String minBalance;

  const MinBalanceCard({super.key, required this.minBalance});

  @override
  Widget build(BuildContext context) {
    return LocationSingleCardWrapper(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
      child: Row(
        children: [
          Image.asset(
            AppConstants.images.balanceMessage,
            height: 36,
            width: 36,
            package: AppConstants.packageImage,
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.localize(NavigatorLocaleKeys.minimum_balance_to_start),
                style: context.textTheme.titleLarge!.copyWith(
                  fontSize: 13,
                ),
              ),
              Text(
                '$minBalance UZS',
                style: context.textTheme.displaySmall!.copyWith(
                  fontSize: 13,
                  color: context.colorScheme.primary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
