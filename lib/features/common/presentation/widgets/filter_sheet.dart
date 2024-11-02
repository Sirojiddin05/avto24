import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';
import 'package:i_watt_app/features/common/presentation/blocs/filter_bloc/filter_bloc.dart';
import 'package:i_watt_app/features/common/presentation/widgets/aplly_filter_button.dart';
import 'package:i_watt_app/features/common/presentation/widgets/filter_first_page.dart';
import 'package:i_watt_app/features/common/presentation/widgets/filter_header.dart';
import 'package:i_watt_app/features/common/presentation/widgets/filter_second_page.dart';
import 'package:i_watt_app/features/common/presentation/widgets/filter_third_page.dart';
import 'package:i_watt_app/generated/locale_keys.g.dart';

class FilterSheet extends StatefulWidget {
  final Function({
    required List<int> powerTypes,
    required List<int> connectorType,
    required List<String> locationStatuses,
    required List<String> petrolTypes,
    required List<String> otherFuelTypes,
  }) onChanged;
  final List<int> selectedPowerTypes;
  final List<int> selectedConnectorTypes;
  final List<String> locationStatuses;
  final List<String> petrolTypes;
  final List<String> otherFuelTypes;

  const FilterSheet({
    super.key,
    required this.onChanged,
    required this.selectedPowerTypes,
    required this.selectedConnectorTypes,
    required this.locationStatuses,
    required this.petrolTypes,
    required this.otherFuelTypes,
  });

  @override
  State<FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<FilterSheet> {
  late final ScrollController firstPageController;
  late final ScrollController secondPageController;
  late final ScrollController thirdPageController;
  late final PageController pageController;
  late final ValueNotifier<bool> haShadow;
  late final FilterBloc filterBloc;

  @override
  void initState() {
    super.initState();
    haShadow = ValueNotifier<bool>(false);
    filterBloc = FilterBloc(
      defaultSelectedConnectorTypes: widget.selectedConnectorTypes,
      defaultSelectedPowerTypes: widget.selectedPowerTypes,
      defaultSelectedStatuses: widget.locationStatuses,
      petrolTypes: widget.petrolTypes,
      otherFuelTypes: widget.otherFuelTypes,
    );
    pageController = PageController();
    firstPageController = ScrollController()..addListener(firstPageControllerListener);
    secondPageController = ScrollController()..addListener(secondPageControllerListener);
    thirdPageController = ScrollController()..addListener(thirdPageControllerListener);
  }

  void firstPageControllerListener() {
    if (firstPageController.offset > 10 && !haShadow.value) {
      haShadow.value = true;
    } else if (firstPageController.offset < 10 && haShadow.value) {
      haShadow.value = false;
    }
  }

  void secondPageControllerListener() {
    if (secondPageController.offset > 50 && !haShadow.value) {
      haShadow.value = true;
    } else if (secondPageController.offset < 50 && haShadow.value) {
      haShadow.value = false;
    }
  }

  void thirdPageControllerListener() {
    if (thirdPageController.offset > 50 && !haShadow.value) {
      haShadow.value = true;
    } else if (thirdPageController.offset < 50 && haShadow.value) {
      haShadow.value = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvoked: (didPop) {
        if (!didPop) {
          return;
        }
        if (pageController.page == 1) {
          pageController.previousPage(duration: const Duration(milliseconds: 200), curve: Curves.linear);
        }
      },
      child: BlocProvider<FilterBloc>.value(
        value: filterBloc,
        child: BlocListener<FilterBloc, FilterState>(
          listenWhen: (previous, current) => previous.page != current.page,
          listener: (context, state) {
            pageController.animateToPage(
              state.page,
              duration: const Duration(milliseconds: 200),
              curve: Curves.decelerate,
            );
            if(state.page==0){
              filterBloc.add(const TemporaryStatesClearedEvent());
              haShadow.value = false;
            }
          },
          child: Container(
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(10),
                topRight: Radius.circular(10),
              ),
              color: context.themedColors.whiteToTangaroa2,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ValueListenableBuilder(
                  valueListenable: haShadow,
                  builder: (context, value, child) {
                    return FilterHeader(hasShadow: value);
                  },
                ),
                Expanded(
                  child: PageView(
                    controller: pageController,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      FilterFirstPage(controller: firstPageController),
                      BlocBuilder<FilterBloc, FilterState>(
                        builder: (ctx, state) {
                          if (state.secondPageType == 0) {
                            return FilterSecondPage(controller: secondPageController);
                          }
                          return FilterThirdPage(controller: thirdPageController);
                        },
                      ),
                    ],
                  ),
                ),
                BlocBuilder<FilterBloc, FilterState>(
                  builder: (context, state) {
                    return ApplyFilterButton(
                      text: state.page == 0 ? LocaleKeys.apply.tr() : LocaleKeys.confirm.tr(),
                      onTap: () {
                        if (state.page == 0) {
                          widget.onChanged(
                            connectorType: state.connectorTypes,
                            locationStatuses: state.statuses,
                            otherFuelTypes: state.otherFuelTypes,
                            petrolTypes: state.petrolTypes,
                            powerTypes: state.powerTypes,
                          );
                          return;
                        }
                        if (state.secondPageType == 1) {
                          context.read<FilterBloc>().add(SelectPetrolTypeEvent());
                          return;
                        }
                        context.read<FilterBloc>().add(const SelectChargingTypeEvent());
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
