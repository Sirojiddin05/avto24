import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:i_watt_app/core/config/app_colors.dart';
import 'package:i_watt_app/core/config/app_icons.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';

class FuelTypeItem extends StatelessWidget {
  const FuelTypeItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 8, 16, 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: ShapeDecoration(
              color: AppColors.aliceBlue,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: SvgPicture.asset(
              AppIcons.fuelStation,
              colorFilter: const ColorFilter.mode(AppColors.dodgerBlue, BlendMode.srcIn),
              width: 24,
              height: 24,
            ),
          ),
          const SizedBox(width: 8),
          Column(
            children: [
              Row(
                children: [
                  Text("AI-92", style: context.textTheme.headlineMedium),
                  const SizedBox(width: 4),
                  SvgPicture.asset(AppIcons.checkCircle), // AppIcons.minusCircle
                ],
              ),
            ],
          ),
          const Spacer(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                "15 800 UZS",
                style: context.textTheme.headlineMedium,
                textAlign: TextAlign.end,
              ),
              Text(
                "10 soat avval",
                style: context.textTheme.labelMedium?.copyWith(color: AppColors.blueBayoux),
                textAlign: TextAlign.end,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
