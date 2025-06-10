import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/config/app_constants.dart';
import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/enums/gasoline_types_enum.dart';
import 'package:avto_24_navigator_package/core/util/enums/other_fuel_types.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/filter_count_badge.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/fuel_type_item.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/sheet_header_widget.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/sheet_wrapper.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_button.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_switch_tile.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

class FuelTypesSheet extends StatefulWidget {
  final List<String> selectedPetrol;
  final List<String> selectedOtherFuelTypes;
  final Function(List<String> selectedPetrol, List<String> selectedOtherFuelTypes) onFuelTypesChanged;

  const FuelTypesSheet(
      {super.key,
      required this.selectedOtherFuelTypes,
      required this.selectedPetrol,
      required this.onFuelTypesChanged});

  @override
  State<FuelTypesSheet> createState() => _FuelTypesSheetState();
}

class _FuelTypesSheetState extends State<FuelTypesSheet> {
  late List<String> selectedGazolines;
  late List<String> selectedOtherFuels;
  late final PageController pageController;

  @override
  void initState() {
    super.initState();
    pageController = PageController()..addListener(() => setState(() {}));
    selectedGazolines = [...widget.selectedPetrol];
    selectedOtherFuels = [...widget.selectedOtherFuelTypes];
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if (pageController.page == 1) {
          pageController.previousPage(duration: const Duration(milliseconds: 200), curve: Curves.linear);
          return false;
        }
        return true;
      },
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
                  titleWidget: Row(
                    children: [
                      AnimatedSwitcher(
                        duration: AppConstants.animationDuration,
                        transitionBuilder: (child, animation) {
                          return SizeTransition(
                            axis: Axis.horizontal,
                            axisAlignment: -1,
                            sizeFactor: animation,
                            child: FadeTransition(
                              opacity: animation,
                              child: child,
                            ),
                          );
                        },
                        child: (pageController.hasClients ? pageController.page == 0 : true)
                            ? SizedBox(width: 8, height: 42)
                            : GestureDetector(
                                onTap: () {
                                  pageController.animateToPage(0,
                                      duration: Duration(milliseconds: 150), curve: Curves.easeInToLinear);
                                  WidgetsBinding.instance.focusManager.primaryFocus?.unfocus();
                                },
                                behavior: HitTestBehavior.opaque,
                                child: Padding(
                                  padding: const EdgeInsets.fromLTRB(16, 8, 0, 16),
                                  child: SvgPicture.asset(
                                    AppConstants.icons.backButton,
                                    package: AppConstants.packageImage,
                                    width: 24,
                                    height: 24,
                                  ),
                                ),
                              ),
                      ),
                      GestureDetector(
                        onTap: () {
                          if ((pageController.hasClients ? pageController.page == 0 : true)) return;
                          pageController.animateToPage(0,
                              duration: Duration(milliseconds: 150), curve: Curves.easeInToLinear);
                          WidgetsBinding.instance.focusManager.primaryFocus?.unfocus();
                        },
                        behavior: HitTestBehavior.opaque,
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(8, 8, 16, 16),
                          child: Text(
                            context.localize(NavigatorLocaleKeys.fuel),
                            style: Theme.of(context).textTheme.displayMedium,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Flexible(
                  child: PageView(
                    controller: pageController,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      SingleChildScrollView(
                        padding: const EdgeInsets.only(top: 8),
                        child: Column(
                          children: [
                            FuelTypeItem(
                              onTap: () {
                                pageController.animateToPage(1,
                                    duration: Duration(milliseconds: 150), curve: Curves.easeInToLinear);
                                // context.read<FilterBloc>().add(const SetSecondPageType(page: 1));
                              },
                              package: AppConstants.packageImage,
                              icon: AppConstants.icons.selectedGasoline,
                              title: context.localize(NavigatorLocaleKeys.gasoline),
                              rippleBaseColor: AppColors.dodgerBlue,
                              badge: Builder(builder: (context) {
                                final count =
                                    PetrolTypes.values.fold(0, (p, e) => selectedGazolines.contains(e.key) ? p + 1 : p);
                                return AnimatedSwitcher(
                                  duration: AppConstants.animationDuration,
                                  transitionBuilder: (child, anim) {
                                    return ScaleTransition(
                                      scale: anim,
                                      child: child,
                                    );
                                  },
                                  child: count > 0 ? FilterCountBadge(count: count) : const SizedBox(),
                                );
                              }),
                            ),
                            Divider(color: context.theme.dividerColor, thickness: 1, height: 1, indent: 68),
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
                                    firstChild: SvgPicture.asset(
                                      fuelType.selectedIcon(),
                                      width: 40,
                                      height: 40,
                                      package: AppConstants.packageImage,
                                    ),
                                    secondChild: SvgPicture.asset(
                                      fuelType.unselectedIcon(),
                                      width: 40,
                                      height: 40,
                                      package: AppConstants.packageImage,
                                    ),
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
                          ],
                        ),
                      ),
                      SingleChildScrollView(
                        padding: const EdgeInsets.only(top: 8),
                        child: Column(
                          children: List.generate(
                            PetrolTypes.values.length,
                            (index) {
                              final gasoline = PetrolTypes.values[index];
                              final isSelected = selectedGazolines.contains(gasoline.key);
                              return WSwitchTile(
                                title: gasoline.title,
                                isSelectedDefault: isSelected,
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                                includeIcon: true,
                                icon: AnimatedCrossFade(
                                  crossFadeState: isSelected ? CrossFadeState.showFirst : CrossFadeState.showSecond,
                                  firstChild: SvgPicture.asset(
                                      package: AppConstants.packageImage,
                                      AppConstants.icons.selectedGasoline,
                                      width: 40,
                                      height: 40),
                                  secondChild: SvgPicture.asset(
                                      package: AppConstants.packageImage,
                                      AppConstants.icons.unselectedGasoline,
                                      width: 40,
                                      height: 40),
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
                            },
                          ),
                        ),
                      ),
                    ],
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
