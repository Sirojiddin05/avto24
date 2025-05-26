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
  late FuelPaymentBloc bloc;
  late final PageController pageController;
  int step = 0;

  @override
  void initState() {
    super.initState();
    pageController = PageController();
    bloc = context.read<FuelPaymentBloc>();
  }

  final stepStops = [.26, .7, .88];

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if (step == 0) {
          // Navigator.pop(context);
          return true;
        }
        setState(() => step -= 1);
        pageController.animateToPage(step, duration: Duration(milliseconds: 100), curve: Curves.easeInToLinear);
        return false;
      },
      child: Column(
        children: [
          ColoredBox(
            color: AppColors.white,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                AnimatedSize(
                  duration: Duration(milliseconds: 100),
                  child: step == 0
                      ? SizedBox(height: 24, width: 16)
                      : GestureDetector(
                          onTap: () {
                            setState(() => step -= 1);
                            pageController.animateToPage(step,
                                duration: Duration(milliseconds: 100), curve: Curves.easeInToLinear);
                          },
                          behavior: HitTestBehavior.opaque,
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(16, 16, 0, 16),
                            child: SvgPicture.asset(
                              AppIcons.chevronLeftBlack,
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
                      if (step != 0) {
                        setState(() => step -= 1);
                        pageController.animateToPage(step,
                            duration: Duration(milliseconds: 100), curve: Curves.easeInToLinear);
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
                      AppIcons.close,
                      colorFilter: ColorFilter.mode(AppColors.raven, BlendMode.srcIn),
                      height: 24,
                      width: 24,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            height: 4,
            width: double.infinity,
            color: AppColors.solitude1,
            alignment: Alignment.centerLeft,
            child: AnimatedContainer(
              duration: Duration(milliseconds: 135),
              width: context.sizeOf.width * stepStops[step],
              color: AppColors.dodgerBlue,
            ),
          ),
          Expanded(
            child: PageView(
              controller: pageController,
              physics: NeverScrollableScrollPhysics(),
              children: [
                SelectFuelTypeView(onNext: () {
                  setState(() => step = 1);
                  pageController.animateToPage(step,
                      duration: Duration(milliseconds: 100), curve: Curves.easeInToLinear);
                }),
                EnterAmountOfFuelView(onNext: () {
                  context.read<FuelPaymentBloc>().add(GetTransactionIdEvent(onSuccess: (result) {
                    if (result) Navigator.pop(context);
                  }));
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
