import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/blocs/fuel_payment_bloc/fuel_payment_bloc.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/payment/enter_amount_of_fuel_view/enter_amount_of_fuel_view.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/payment/select_fuel_type_view/select_fuel_type_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PaymentPresentSheet extends StatefulWidget {
  const PaymentPresentSheet({super.key});

  @override
  State<PaymentPresentSheet> createState() => _PaymentPresentSheetState();
}

class _PaymentPresentSheetState extends State<PaymentPresentSheet> {
  late final FuelPaymentBloc bloc;
  late final PageController pageController;
  late final ValueNotifier<int> step;

  @override
  void initState() {
    super.initState();
    pageController = PageController();
    step = ValueNotifier<int>(0);
    bloc = context.read<FuelPaymentBloc>();
  }

  final stepStops = [.26, .7, .88];

  @override
  Widget build(BuildContext context) {
    return PaymentStepControllerProvider(
      controller: pageController,
      child: WillPopScope(
        onWillPop: () async {
          if (step.value == 0) {
            return true;
          }
          pageController.animateToPage(
            step.value - 1,
            duration: Duration(milliseconds: 100),
            curve: Curves.easeInToLinear,
          );
          return false;
        },
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ValueListenableBuilder(
                  valueListenable: step,
                  builder: (context, step, child) {
                    return AnimatedSize(
                      duration: Duration(milliseconds: 100),
                      child: step == 0 ? SizedBox(height: 24, width: 16) : child ?? const SizedBox.shrink(),
                    );
                  },
                  child: GestureDetector(
                    onTap: () {
                      pageController.animateToPage(
                        step.value - 1,
                        duration: Duration(milliseconds: 100),
                        curve: Curves.easeInToLinear,
                      );
                    },
                    behavior: HitTestBehavior.opaque,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 16, 0, 16),
                      child: SvgPicture.asset(
                        AppConstants.icons.chevronLeftBlack,
                        package: AppConstants.packageImage,
                        colorFilter: ColorFilter.mode(AppColors.raven, BlendMode.srcIn),
                        height: 24,
                        width: 24,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      if (step.value != 0) {
                        pageController.animateToPage(
                          step.value - 1,
                          duration: Duration(milliseconds: 100),
                          curve: Curves.easeInToLinear,
                        );
                      }
                    },
                    behavior: HitTestBehavior.opaque,
                    child: Text(
                      context.localize(NavigatorLocaleKeys.column_and_fuel),
                      style: context.textTheme.displayMedium?.copyWith(height: 1),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: SvgPicture.asset(
                      AppConstants.icons.close,
                      package: AppConstants.packageImage,
                      colorFilter: ColorFilter.mode(AppColors.raven, BlendMode.srcIn),
                      height: 24,
                      width: 24,
                    ),
                  ),
                ),
              ],
            ),
            ValueListenableBuilder(
                valueListenable: step,
                builder: (context, step, child) {
                  return Container(
                    height: 4,
                    width: double.infinity,
                    color: AppColors.solitude1,
                    alignment: Alignment.centerLeft,
                    child: AnimatedContainer(
                      duration: Duration(milliseconds: 135),
                      width: context.sizeOf.width * stepStops[step],
                      color: AppColors.dodgerBlue,
                    ),
                  );
                }
            ),
            Expanded(
              child: PageView(
                controller: pageController,
                physics: NeverScrollableScrollPhysics(),
                onPageChanged: (index) => step.value = index,
                children: [
                  const SelectFuelTypeView(),
                  const EnterAmountOfFuelView(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PaymentStepControllerProvider extends InheritedWidget {
  final PageController controller;

  const PaymentStepControllerProvider({
    super.key,
    required super.child,
    required this.controller,
  });

  static PaymentStepControllerProvider of(BuildContext context) {
    final result = context.dependOnInheritedWidgetOfExactType<PaymentStepControllerProvider>();
    assert(result != null, 'No PaymentStepControllerProvider found in context');
    return result!;
  }

  @override
  bool updateShouldNotify(PaymentStepControllerProvider oldWidget) => false;
}
