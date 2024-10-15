import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:i_watt_app/core/config/app_colors.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';
import 'package:i_watt_app/features/common/presentation/widgets/adaptive_dialog.dart';
import 'package:i_watt_app/features/common/presentation/widgets/default_text_field.dart';
import 'package:i_watt_app/features/common/presentation/widgets/present_sheet_header.dart';
import 'package:i_watt_app/features/common/presentation/widgets/w_button.dart';
import 'package:i_watt_app/generated/locale_keys.g.dart';

class FuelPriceCard extends StatefulWidget {
  final String fuelMark;
  const FuelPriceCard({super.key, required this.fuelMark});

  @override
  State<FuelPriceCard> createState() => _FuelPriceCardState();
}

class _FuelPriceCardState extends State<FuelPriceCard> {
  late final TextEditingController fuelController;
  bool? isSelected;

  @override
  void initState() {
    fuelController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    fuelController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.fuelMark, style: context.textTheme.headlineLarge!.copyWith(color: AppColors.tangaroa)),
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
                            left: 0, right: 0, top: 0, bottom: MediaQuery.of(context).viewInsets.bottom + 16),
                        child: Column(
                          children: [
                            PresentSheetHeader(
                              isTitleCentered: false,
                              title: "AI-80",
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
                                  hintText: "Narxni kiriting",
                                  controller: fuelController,
                                  onChanged: (value) {}),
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
                      border: Border.all(color: AppColors.fieldBorderZircon),
                    ),
                    child: Text(
                      fuelController.text.isEmpty ? "Narxi yoq" : fuelController.text,
                      style: context.textTheme.bodyMedium!.copyWith(fontWeight: FontWeight.w400),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              GestureDetector(
                onTap: () {
                  setState(() {
                    isSelected = true;
                  });
                },
                child: Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: isSelected == true ? AppColors.limeGreen : AppColors.limeGreen.withOpacity(0.12)),
                    padding: const EdgeInsets.fromLTRB(28, 10, 28, 10),
                    child: Text(
                      "Bor",
                      style: context.textTheme.bodySmall!
                          .copyWith(color: isSelected == true ? AppColors.white : AppColors.black),
                    )),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () {
                  showCustomAdaptiveDialog(
                    context,
                    title: LocaleKeys.you_sure_the_fuel_does_not_exist.tr(),
                    confirmText: LocaleKeys.confirm.tr(),
                    cancelText: LocaleKeys.cancel.tr(),
                    onConfirm: () {
                      setState(() {
                        isSelected = false;
                      });
                      Navigator.of(context).pop();
                    },
                  );
                },
                child: Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: isSelected == false ? AppColors.amaranth : AppColors.amaranth.withOpacity(0.12)),
                  padding: const EdgeInsets.fromLTRB(28, 10, 28, 10),
                  child: Text(
                    "Yo‘q",
                    style: context.textTheme.bodySmall!
                        .copyWith(color: isSelected == false ? AppColors.white : AppColors.black),
                  ),
                ),
              )
            ],
          ),
          const SizedBox(height: 16),
          Divider(color: context.theme.dividerColor, height: 0, thickness: 1),
        ],
      );
}
