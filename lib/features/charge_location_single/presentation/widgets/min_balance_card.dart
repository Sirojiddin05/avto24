import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/images_asset_bundle_wrapper.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:avto_24_navigator_package/core/config/app_images.dart';
import 'package:avto_24_navigator_package/core/config/storage_keys.dart';
import 'package:avto_24_navigator_package/core/services/storage_repository.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/core/util/my_functions.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/presentation/widgets/location_single_card_wrapper.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';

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
          AssetBundleWrapper(child: Image.asset(AppImages.balanceMessage, height: 36, width: 36)),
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
