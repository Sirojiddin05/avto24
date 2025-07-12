import 'dart:developer';

import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/core/util/my_functions.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/adaptive_dialog.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/changed_fuel_data_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/fuels_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/your_reports_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/change_price_bottom_sheet.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/change_language_bloc/change_language_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FuelPriceCard extends StatefulWidget {
  final List<ChangedFuelDataEntity> changedFuels;
  final FuelsEntity fuelsEntity;
  final List<YourReportsEntity>? yourReportsEntity;
  final TextEditingController fuelController;
  final bool? isSelected;
  final ValueChanged<bool?> onAvailabilityChanged;
  final ValueChanged<String> onValueChanged;

  const FuelPriceCard({
    super.key,
    required this.changedFuels,
    required this.fuelsEntity,
    required this.fuelController,
    required this.isSelected,
    required this.onAvailabilityChanged,
    required this.onValueChanged,
    this.yourReportsEntity,
  });

  @override
  State<FuelPriceCard> createState() => _FuelPriceCardState();
}

class _FuelPriceCardState extends State<FuelPriceCard> {
  late final bool shouldDisableFuelPrice;

  @override
  void initState() {
    super.initState();
    shouldDisableFuelPrice = MyFunctions.shouldDisableFuelPrice(widget.yourReportsEntity);
  }

  @override
  Widget build(BuildContext context) => IgnorePointer(
        ignoring: shouldDisableFuelPrice,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  MyFunctions.fuelType(widget.fuelsEntity.type),
                  style: context.textTheme.headlineLarge!.copyWith(
                    color: AppColors.tangaroa,
                  ),
                ),
                if (widget.yourReportsEntity != null && widget.yourReportsEntity!.isNotEmpty) ...{
                  const SizedBox(width: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 4,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.solitude1,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      MyFunctions.getFormattedLeftDate(
                        DateTime.parse(widget.yourReportsEntity!.first.nextReportAt),
                      ),
                      style: context.textTheme.labelMedium?.copyWith(
                        color: AppColors.cyprus,
                      ),
                    ),
                  )
                }
              ],
            ),
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      if (widget.isSelected == false) return;
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        builder: (_) => BlocProvider.value(
                          value: context.read<LanguageBloc>(),
                          child: ChangePriceBottomSheet(
                            title: MyFunctions.fuelType(widget.fuelsEntity.type),
                            fuelController: widget.fuelController,
                            onValueChanged: widget.onValueChanged,
                            initialValue: widget.fuelController.text,
                          ),
                        ),
                      );
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: widget.isSelected == false || shouldDisableFuelPrice ? AppColors.solitude : AppColors.white,
                        border: widget.isSelected==true
                            ? Border.all(
                                color: AppColors.limeGreen,
                              )
                            : widget.isSelected == false || shouldDisableFuelPrice
                                ? Border.all(
                                    color: AppColors.solitude,
                                  )
                                : Border.all(
                                    color: AppColors.fieldBorderZircon,
                                  ),
                      ),
                      child: Text(
                        widget.fuelController.text.isEmpty ? context.localize(NavigatorLocaleKeys.no_price) : widget.fuelController.text,
                        style: context.textTheme.bodyMedium!.copyWith(
                          fontWeight: FontWeight.w400,
                          color: widget.isSelected == false || shouldDisableFuelPrice ? AppColors.grey : null,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      widget.onAvailabilityChanged(true);
                    });
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: widget.isSelected == true ? AppColors.limeGreen : AppColors.limeGreen.withOpacity(0.12)),
                    padding: const EdgeInsets.fromLTRB(28, 10, 28, 10),
                    child: Text(
                      context.localize(NavigatorLocaleKeys.available),
                      style: context.textTheme.bodySmall!.copyWith(
                        color: widget.isSelected == true ? AppColors.white : AppColors.black,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () {
                    showCustomAdaptiveDialog(
                      context,
                      title: context.readLocalize(
                        NavigatorLocaleKeys.you_sure_the_fuel_does_not_exist,
                        [MyFunctions.fuelType(widget.fuelsEntity.type)],
                      ),
                      confirmText: context.readLocalize(NavigatorLocaleKeys.confirm),
                      cancelText: context.readLocalize(NavigatorLocaleKeys.cancel),
                      onConfirm: () {
                        setState(() {
                          widget.onAvailabilityChanged(false);
                        });
                      },
                    );
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: widget.isSelected == false ? AppColors.amaranth : AppColors.amaranth.withOpacity(0.12)),
                    padding: const EdgeInsets.fromLTRB(28, 10, 28, 10),
                    child: Text(
                      context.localize(NavigatorLocaleKeys.not_available),
                      style: context.textTheme.bodySmall!.copyWith(color: widget.isSelected == false ? AppColors.white : AppColors.black),
                    ),
                  ),
                )
              ],
            ),
            const SizedBox(height: 16),
            Divider(color: context.theme.dividerColor, height: 0, thickness: 1),
          ],
        ),
      );
}
