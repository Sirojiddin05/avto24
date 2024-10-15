import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:i_watt_app/core/config/app_colors.dart';
import 'package:i_watt_app/core/config/app_icons.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';

class FuelTypeItem extends StatelessWidget {
  final bool notAvailable;
  final bool cheapestOne;
  const FuelTypeItem({super.key, required this.notAvailable, required this.cheapestOne});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 8, 16, 8),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: ColorFiltered(
              colorFilter: ColorFilter.mode(notAvailable ? Colors.grey : AppColors.transparent, BlendMode.hue),
              child: Container(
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
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    foregroundDecoration: BoxDecoration(
                      color: notAvailable ? AppColors.white.withOpacity(.8) : AppColors.transparent,
                    ),
                    child: Text("AI-92", style: context.textTheme.headlineMedium),
                  ),
                  const SizedBox(width: 4),
                  SvgPicture.asset(notAvailable ? AppIcons.minusCircle : AppIcons.checkCircle),
                ],
              ),
              const SizedBox(height: 2),
              if (notAvailable || cheapestOne)
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 6),
                  decoration: BoxDecoration(
                    color: cheapestOne ? AppColors.cyprus : AppColors.amaranth.withOpacity(.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: cheapestOne
                      ? Row(
                          children: [
                            SvgPicture.asset(AppIcons.flash2),
                            const SizedBox(width: 2),
                            Text(
                              "Eng arzon",
                              style: context.textTheme.titleMedium?.copyWith(fontSize: 11, color: AppColors.white),
                            ),
                          ],
                        )
                      : Text(
                          "Hozirda yo‘q",
                          style: context.textTheme.titleMedium?.copyWith(fontSize: 11, color: AppColors.amaranth),
                        ),
                ),
            ],
          ),
          const Spacer(),
          Container(
            foregroundDecoration: BoxDecoration(
              color: notAvailable ? AppColors.white.withOpacity(.8) : AppColors.transparent,
            ),
            child: Column(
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
          ),
        ],
      ),
    );
  }
}
