import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/config/app_constants.dart';
import 'package:avto_24_navigator_package/core/config/app_icons.dart';
import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/filter_bloc/filter_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/filter_clear_button.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/images_asset_bundle_wrapper.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/sheet_header_container.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

class FilterHeader extends StatefulWidget {
  final bool hasShadow;

  const FilterHeader({super.key, required this.hasShadow});

  @override
  State<FilterHeader> createState() => _FilterHeaderState();
}

class _FilterHeaderState extends State<FilterHeader> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<RelativeRect> _offsetAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: AppConstants.animationDuration,
      vsync: this,
    );
    _offsetAnimation = RelativeRectTween(
      begin: const RelativeRect.fromLTRB(0, 0, 0, 0), // Start in the center
      end: const RelativeRect.fromLTRB(-48, 0, 48, 0), // Slide to the left
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.linear,
    ));
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: AppConstants.animationDuration,
      decoration: BoxDecoration(
        color: context.colorScheme.primaryContainer,
        borderRadius: const BorderRadius.only(
          topRight: Radius.circular(16),
          topLeft: Radius.circular(16),
        ),
        boxShadow: widget.hasShadow
            ? [
                BoxShadow(
                  color: AppColors.baliHai.withOpacity(0.14),
                  blurRadius: 32,
                  offset: const Offset(0, 4),
                ),
              ]
            : null,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SheetHeadContainer(),
          Stack(
            alignment: Alignment.center,
            children: [
              Row(
                children: [
                  BlocBuilder<FilterBloc, FilterState>(
                    builder: (context, state) {
                      return AnimatedSwitcher(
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
                        child: state.page == 0
                            ? const Align(
                                alignment: Alignment.centerLeft,
                                child: FilterClearButton(),
                              )
                            : GestureDetector(
                                onTap: () {
                                  context.read<FilterBloc>().add(const SetPageEvent(page: 0));
                                  WidgetsBinding.instance.focusManager.primaryFocus?.unfocus();
                                },
                                behavior: HitTestBehavior.opaque,
                                child: Padding(
                                  padding: const EdgeInsets.fromLTRB(16, 12, 8, 18),
                                  child: AssetBundleWrapper(child: SvgPicture.asset(AppIcons.backButton)),
                                ),
                              ),
                      );
                    },
                  ),
                  const Spacer(),
                  Align(
                    alignment: Alignment.centerRight,
                    child: GestureDetector(
                      onTap: () {
                        WidgetsBinding.instance.focusManager.primaryFocus?.unfocus();
                        Navigator.pop(context);
                      },
                      behavior: HitTestBehavior.opaque,
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                        child: AssetBundleWrapper(child: SvgPicture.asset(AppIcons.closeBoldGrey)),
                      ),
                    ),
                  )
                ],
              ),
              BlocConsumer<FilterBloc, FilterState>(
                buildWhen: (previous, current) {
                  final pageChanged = previous.page != current.page;
                  final secondPageTypeChanged = previous.secondPageType != current.secondPageType;
                  return pageChanged || secondPageTypeChanged;
                },
                listenWhen: (previous, current) => previous.page != current.page,
                listener: (context, state) {
                  if (state.page == 1 || state.page == 2) {
                    _controller.forward();
                  } else {
                    _controller.reverse();
                  }
                },
                builder: (context, state) {
                  final page = state.page;
                  return AnimatedBuilder(
                    animation: _controller,
                    builder: (BuildContext context, Widget? child) {
                      return Positioned(
                        left: (1 - _controller.value) * 100,
                        right: state.page == 0 ? 100 : null,
                        child: child ?? const SizedBox.shrink(),
                      );
                    },
                    child: GestureDetector(
                      onTap: () {
                        context.read<FilterBloc>().add(const SetPageEvent(page: 0));
                        WidgetsBinding.instance.focusManager.primaryFocus?.unfocus();
                      },
                      behavior: HitTestBehavior.opaque,
                      child: Padding(
                        padding: EdgeInsets.only(bottom: 6, left: page == 0 ? 0 : 48),
                        child: Align(
                          child: Text(
                            getTitle(page, state.secondPageType, context),
                            key: ValueKey(page),
                            style: context.textTheme.displayMedium,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
          Divider(height: 0, thickness: 1, color: context.theme.dividerColor),
        ],
      ),
    );
  }

  String getTitle(int page, int secondPageType, BuildContext context) {
    if (page == 0) {
      return context.localize(NavigatorLocaleKeys.filter);
    }
    if (secondPageType == 0) {
      return context.localize(NavigatorLocaleKeys.electric_station_types);
    }
    return context.localize(NavigatorLocaleKeys.gasoline_types);
  }
}
