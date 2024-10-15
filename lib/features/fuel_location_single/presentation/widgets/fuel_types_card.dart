import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:i_watt_app/core/config/app_colors.dart';
import 'package:i_watt_app/core/config/app_icons.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/widgets/location_single_card_wrapper.dart';
import 'package:i_watt_app/features/common/presentation/widgets/w_button.dart';
import 'package:i_watt_app/features/fuel_location_single/presentation/widgets/review/fuel_type_item.dart';

class FuelTypesCard extends StatelessWidget {
  const FuelTypesCard({super.key});

  @override
  Widget build(BuildContext context) {
    return LocationSingleCardWrapper(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 6, 16, 0),
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            separatorBuilder: (context, index) => const Divider(height: 1, indent: 60),
            itemCount: 7,
            itemBuilder: (context, index) {
              return FuelTypeItem(notAvailable: index == 2, cheapestOne: index == 0);
            },
          ),
          WButton(
            onTap: () {},
            color: AppColors.solitude,
            borderRadius: 8,
            margin: const EdgeInsets.fromLTRB(16, 10, 16, 16),
            padding: const EdgeInsets.all(10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(AppIcons.send),
                const SizedBox(width: 6),
                Text("Narxni yuborish", style: context.textTheme.bodySmall),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
