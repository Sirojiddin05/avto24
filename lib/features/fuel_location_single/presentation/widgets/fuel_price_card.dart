import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:i_watt_app/core/config/app_colors.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';
import 'package:i_watt_app/core/util/my_functions.dart';
import 'package:i_watt_app/features/common/presentation/widgets/adaptive_dialog.dart';
import 'package:i_watt_app/features/common/presentation/widgets/default_text_field.dart';
import 'package:i_watt_app/features/common/presentation/widgets/present_sheet_header.dart';
import 'package:i_watt_app/features/common/presentation/widgets/w_button.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/entities/changed_fuel_data_entity.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/entities/fuels_entity.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/entities/your_reports_entity.dart';
import 'package:i_watt_app/generated/locale_keys.g.dart';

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
                      showModalBottomSheet(
                        context: context,
                        builder: (_) => SafeArea(
                          minimum: EdgeInsets.only(
                              left: 0, right: 0, top: 0, bottom: MediaQuery.of(context).viewInsets.bottom),
                          child: Column(
                            children: [
                              PresentSheetHeader(
                                isTitleCentered: false,
                                title: widget.fuelsEntity.type,
                                titleFotSize: 18,
                                paddingOfCloseIcon: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                                onCloseTap: () {
                                  Navigator.pop(context);
                                },
                              ),
                              Padding(
                                padding: const EdgeInsets.all(16),
                                child: DefaultTextField(
                                  autoFocus: true,
                                  keyboardType: TextInputType.number,
                                  hintText: LocaleKeys.input_price.tr(),
                                  controller: widget.fuelController,
                                  onChanged: widget.onValueChanged,
                                ),
                              ),
                              const SizedBox(height: 16),
                              WButton(
                                margin: const EdgeInsets.symmetric(horizontal: 16),
                                onTap: () {
                                  Navigator.pop(context);
                                  setState(() {});
                                },
                                text: LocaleKeys.save.tr(),
                              ),
                              const SizedBox(height: 22),
                            ],
                          ),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: shouldDisableFuelPrice ? AppColors.solitude : AppColors.white,
                        border: shouldDisableFuelPrice
                            ? const Border()
                            : Border.all(
                                color: AppColors.fieldBorderZircon,
                              ),
                      ),
                      child: Text(
                        widget.fuelController.text.isEmpty ? LocaleKeys.no_price.tr() : widget.fuelController.text,
                        style: context.textTheme.bodyMedium!.copyWith(fontWeight: FontWeight.w400),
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
                  child: Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: widget.isSelected == true ? AppColors.limeGreen : AppColors.limeGreen.withOpacity(0.12)),
                    padding: const EdgeInsets.fromLTRB(28, 10, 28, 10),
                    child: Text(
                      LocaleKeys.available.tr(),
                      style: context.textTheme.bodySmall!
                          .copyWith(color: widget.isSelected == true ? AppColors.white : AppColors.black),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () {
                    showCustomAdaptiveDialog(
                      context,
                      title: LocaleKeys.you_sure_the_fuel_does_not_exist
                          .tr(args: [MyFunctions.fuelType(widget.fuelsEntity.type)]),
                      confirmText: LocaleKeys.confirm.tr(),
                      cancelText: LocaleKeys.cancel.tr(),
                      onConfirm: () {
                        setState(() {
                          widget.onAvailabilityChanged(false);
                        });
                      },
                    );
                  },
                  child: Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: widget.isSelected == false ? AppColors.amaranth : AppColors.amaranth.withOpacity(0.12)),
                    padding: const EdgeInsets.fromLTRB(28, 10, 28, 10),
                    child: Text(
                      LocaleKeys.not_available.tr(),
                      style: context.textTheme.bodySmall!
                          .copyWith(color: widget.isSelected == false ? AppColors.white : AppColors.black),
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
