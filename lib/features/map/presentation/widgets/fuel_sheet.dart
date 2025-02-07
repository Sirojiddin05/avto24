import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/images_asset_bundle_wrapper.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:avto_24_navigator_package/core/config/app_icons.dart';
import 'package:avto_24_navigator_package/core/util/enums/gasoline_types_enum.dart';
import 'package:avto_24_navigator_package/core/util/enums/other_fuel_types.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/sheet_header_widget.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/sheet_wrapper.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_button.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_switch_tile.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';

class FuelTypesSheet extends StatefulWidget {
  final List<String> selectedPetrol;
  final List<String> selectedOtherFuelTypes;
  final Function(List<String> selectedPetrol, List<String> selectedOtherFuelTypes) onFuelTypesChanged;

  const FuelTypesSheet(
      {super.key, required this.selectedOtherFuelTypes, required this.selectedPetrol, required this.onFuelTypesChanged});

  @override
  State<FuelTypesSheet> createState() => _FuelTypesSheetState();
}

class _FuelTypesSheetState extends State<FuelTypesSheet> {
  late List<String> selectedGazolines;
  late List<String> selectedOtherFuels;

  @override
  void initState() {
    super.initState();
    selectedGazolines = [...widget.selectedPetrol];
    selectedOtherFuels = [...widget.selectedOtherFuelTypes];
  }

  @override
  Widget build(BuildContext context) {
    return AssetBundleWrapper(
      child: AnnotatedRegion(
        value: SystemUiOverlayStyle.light.copyWith(
          systemNavigationBarColor: context.themedColors.whiteToCyprus,
        ),
        child: Padding(
          padding: EdgeInsets.only(
            top: MediaQueryData.fromView(View.of(context)).padding.top,
          ),
          child: SheetWrapper(
            color: context.colorScheme.surface,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SheetHeaderWidget(
                  title: context.localize(NavigatorLocaleKeys.fuel),
                ),
                Flexible(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.only(top: 10),
                    child: Column(children: [
                      ...List.generate(PetrolTypes.values.length, (index) {
                        final gasoline = PetrolTypes.values[index];
                        final isSelected = selectedGazolines.contains(gasoline.key);
                        return WSwitchTile(
                          title: gasoline.title,
                          isSelectedDefault: isSelected,
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                          includeIcon: true,
                          icon: AnimatedCrossFade(
                            crossFadeState: isSelected ? CrossFadeState.showFirst : CrossFadeState.showSecond,
                            firstChild: SvgPicture.asset(AppIcons.selectedGasoline, width: 40, height: 40),
                            secondChild: SvgPicture.asset(AppIcons.unSelectedGasoline, width: 40, height: 40),
                            duration: const Duration(milliseconds: 300),
                          ),
                          onSwitch: (val) {
                            if (val) {
                              selectedGazolines = [...selectedGazolines, gasoline.key];
                            } else {
                              selectedGazolines.remove(gasoline.key);
                              selectedGazolines = [...selectedGazolines];
                            }
                            setState(() {});
                          },
                        );
                      }),
                      ...List.generate(
                        OtherFuelTypes.values.length,
                        (index) {
                          final fuelType = OtherFuelTypes.values[index];
                          final isSelected = selectedOtherFuels.contains(fuelType.key);
                          return WSwitchTile(
                            title: fuelType.title.tr(),
                            isSelectedDefault: isSelected,
                            hasDivider: index != OtherFuelTypes.values.length - 1,
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                            includeIcon: true,
                            icon: AnimatedCrossFade(
                              crossFadeState: isSelected ? CrossFadeState.showFirst : CrossFadeState.showSecond,
                              firstChild: SvgPicture.asset(fuelType.selectedIcon, width: 40, height: 40),
                              secondChild: SvgPicture.asset(fuelType.unselectedIcon, width: 40, height: 40),
                              duration: const Duration(milliseconds: 300),
                            ),
                            onSwitch: (val) {
                              if (val) {
                                selectedOtherFuels = [...selectedOtherFuels, fuelType.key];
                              } else {
                                selectedOtherFuels.remove(fuelType.key);
                                selectedOtherFuels = [...selectedOtherFuels];
                              }
                              setState(() {});
                            },
                            switchColor: fuelType.selectedColor,
                          );
                        },
                      ),
                    ]),
                  ),
                ),
                WButton(
                  onTap: () {
                    widget.onFuelTypesChanged(selectedGazolines, selectedOtherFuels);
                    Navigator.pop(context);
                  },
                  text: context.localize(NavigatorLocaleKeys.save),
                  margin: EdgeInsets.fromLTRB(16, 16, 16, context.padding.bottom + 4),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
