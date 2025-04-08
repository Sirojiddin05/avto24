import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:avto_24_navigator_package/core/config/app_constants.dart';
import 'package:avto_24_navigator_package/core/config/app_icons.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/sheet_close_button.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/add_car_bloc/add_car_bloc.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/widgets/step_representing_divider.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';

class AddCarSheetHeader extends StatefulWidget {
  const AddCarSheetHeader({super.key});

  @override
  State<AddCarSheetHeader> createState() => _AddCarSheetHeaderState();
}

class _AddCarSheetHeaderState extends State<AddCarSheetHeader> with TickerProviderStateMixin {
  late final AnimationController backButtonController;

  final List<String> titles = [
    NavigatorLocaleKeys.add_car,
    NavigatorLocaleKeys.choose_model,
    NavigatorLocaleKeys.connector_type,
    NavigatorLocaleKeys.additional_information,
  ];

  @override
  void initState() {
    super.initState();
    backButtonController = AnimationController(vsync: this, duration: AppConstants.animationDuration);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AddCarBloc, AddCarState>(
      listenWhen: (o, n) => o.currentStep != n.currentStep,
      buildWhen: (o, n) => o.currentStep != n.currentStep,
      listener: (ctx, state) {
        if (state.currentStep == 0) {
          backButtonController.reverse();
        } else if (state.currentStep == 1) {
          backButtonController.forward();
        }
      },
      builder: (context, state) {
        final step = state.currentStep;
        return Column(
          children: [
            Row(
              children: [
                AnimatedSwitcher(
                  duration: AppConstants.animationDuration,
                  transitionBuilder: (child, animation) {
                    return SizeTransition(
                      axis: Axis.horizontal,
                      sizeFactor: animation,
                      child: child,
                    );
                  },
                  child: step > 0
                      ? GestureDetector(
                          onTap: () {
                            if (step > 0) {
                              context.read<AddCarBloc>().add(SwitchToPreviousStep());
                              WidgetsBinding.instance.focusManager.primaryFocus?.unfocus();
                            }
                          },
                          behavior: HitTestBehavior.opaque,
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(16, 16, 4, 16),
                            child: SvgPicture.asset(
                              AppIcons.chevronLeftBlack,
                            ),
                          ),
                        )
                      : const SizedBox(
                          width: 16,
                        ),
                ),
                GestureDetector(
                  onTap: () {
                    if (step > 0) {
                      context.read<AddCarBloc>().add(SwitchToPreviousStep());
                      WidgetsBinding.instance.focusManager.primaryFocus?.unfocus();
                    }
                  },
                  behavior: HitTestBehavior.opaque,
                  child: AnimatedSwitcher(
                    duration: AppConstants.animationDuration,
                    transitionBuilder: (child, animation) {
                      return SizeTransition(
                        axis: Axis.horizontal,
                        sizeFactor: animation,
                        child: FadeTransition(
                          opacity: animation,
                          child: child,
                        ),
                      );
                    },
                    child: Text(
                      getTitle(state, context),
                      key: ValueKey(context.localize(titles[state.currentStep])),
                      style: context.textTheme.displayMedium,
                    ),
                  ),
                ),
                const Spacer(),
                SheetCloseButton(
                  onTap: () => Navigator.pop(context),
                  padding: const EdgeInsets.all(16),
                )
              ],
            ),
            StepRepresentingDivider(
              step: state.currentStep,
            ),
          ],
        );
      },
    );
  }

  String getTitle(AddCarState state, BuildContext context) {
    if (state.currentStep == 1 && state.car.model == 0) {
      return "${context.localize(NavigatorLocaleKeys.other_feminine)} ${context.localize(NavigatorLocaleKeys.brand_small)}";
    }
    return context.localize(titles[state.currentStep]);
  }
}
