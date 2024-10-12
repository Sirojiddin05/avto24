import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:i_watt_app/core/config/app_icons.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';
import 'package:i_watt_app/features/map/presentation/widgets/fuel_sheet.dart';
import 'package:i_watt_app/features/map/presentation/widgets/quick_filter_row.dart';
import 'package:i_watt_app/generated/locale_keys.g.dart';

class MapQuickFilters extends StatelessWidget {
  final AnimationController headerSizeController;
  const MapQuickFilters({
    super.key,
    required this.headerSizeController,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      right: 10,
      left: 10,
      bottom: 0,
      child: SizeTransition(
        axisAlignment: -1,
        sizeFactor: headerSizeController,
        child: Padding(
          padding: EdgeInsets.only(
            bottom: context.padding.bottom + 12,
          ),
          child: Row(
            children: [
              Expanded(
                child: QuickFilterWidget(
                  title: LocaleKeys.fuel.tr(),
                  icon: AppIcons.fuel,
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      useRootNavigator: true,
                      backgroundColor: Colors.transparent,
                      builder: (ctx) {
                        return const FuelTypesSheet(
                          selectedGazolines: [],
                          selectedOtherFuelTypes: [],
                        );
                      },
                    );
                  },
                ),
              ),
              Expanded(
                child: QuickFilterWidget(
                  title: LocaleKeys.all.tr(),
                  icon: AppIcons.clock,
                  onTap: () {},
                ),
              ),
              Expanded(
                child: QuickFilterWidget(
                  title: LocaleKeys.facilities.tr(),
                  icon: AppIcons.wc,
                  onTap: () {},
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
