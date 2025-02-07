import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/images_asset_bundle_wrapper.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:avto_24_navigator_package/core/config/app_constants.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/filter_bloc/filter_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/aplly_filter_button.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/filter_first_page.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/filter_header.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/filter_second_page.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/filter_third_page.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';

class FilterSheet extends StatefulWidget {
  const FilterSheet({
    super.key,
  });

  @override
  State<FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<FilterSheet> with TickerProviderStateMixin {
  late final ScrollController firstPageController;
  late final ScrollController secondPageController;
  late final ScrollController thirdPageController;
  late final PageController pageController;
  late final ValueNotifier<bool> haShadow;
  late final FilterBloc filterBloc;
  late final AnimationController buttonSizeController;

  @override
  void initState() {
    super.initState();
    haShadow = ValueNotifier<bool>(false);
    filterBloc = context.read<FilterBloc>();
    pageController = PageController();
    buttonSizeController = AnimationController(
      vsync: this,
      duration: AppConstants.animationDuration,
      value: 1,
    );
    firstPageController = ScrollController()..addListener(firstPageControllerListener);
    secondPageController = ScrollController()..addListener(secondPageControllerListener);
    thirdPageController = ScrollController()..addListener(thirdPageControllerListener);
  }

  @override
  void deactivate() {
    filterBloc.add(SynchronizeActualWithTemporary());
    super.deactivate();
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
            if (state.page == 0) {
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
                            return AssetBundleWrapper(child: FilterSecondPage(controller: secondPageController));
                          }
                          return AssetBundleWrapper(child: FilterThirdPage(controller: thirdPageController));
                        },
                      ),
                    ],
                  ),
                ),
                BlocListener<FilterBloc, FilterState>(
                  listenWhen: (o, n) => o.page != n.page,
                  listener: (ctx, state) {
                    if (state.page == 0) {
                      buttonSizeController.forward();
                    } else {
                      buttonSizeController.reverse();
                    }
                  },
                  child: SizeTransition(
                    sizeFactor: buttonSizeController,
                    axisAlignment: -1,
                    child: ApplyFilterButton(
                      text: context.localize(NavigatorLocaleKeys.apply),
                      onTap: () {
                        context.read<FilterBloc>().add(SetFilterEvent());
                        Navigator.pop(context);
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
