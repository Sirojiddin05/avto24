import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/usecases/get_fuel_station_data_use_case.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/usecases/get_transaction_id_use_case.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/blocs/fuel_payment_bloc/fuel_payment_bloc.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/payment/enter_amount_of_fuel_view/enter_amount_of_fuel_view.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/payment/select_fuel_type_view/select_fuel_type_view.dart';
import 'package:avto_24_navigator_package/service_locator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PaymentPresentSheet extends StatefulWidget {
  final int id;
  const PaymentPresentSheet({super.key, required this.id});

  @override
  State<PaymentPresentSheet> createState() => _PaymentPresentSheetState();
}

class _PaymentPresentSheetState extends State<PaymentPresentSheet> {
  late FuelPaymentBloc bloc;
  int step = 0;

  @override
  void initState() {
    super.initState();
    bloc = FuelPaymentBloc(
      getFuelStationDataUseCase: GetFuelStationDataUseCase(navigatorServiceLocator()),
      getTransactionIdUseCase: GetTransactionIdUseCase(navigatorServiceLocator()),
    )..add(GetStationColumnsEvent(widget.id));
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => bloc,
      child: Builder(builder: (context) {
        return PopScope(
          onPopInvokedWithResult: (didPop, result) {
            if (step == 0) {
              // Navigator.pop(context);
              return;
            }
            setState(() => step -= 1);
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
                              onTap: () => setState(() => step -= 1),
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
                          if (step == 2) return;
                          setState(() => step += 1);
                        },
                        child: Text(
                          "Kolonka va yoqilg‘i",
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
                  width: context.sizeOf.width * [.26, .7, .88][step],
                  color: AppColors.dodgerBlue,
                ),
              ),
              Expanded(
                child: PageView(
                  physics: NeverScrollableScrollPhysics(),
                  children: [
                    SelectFuelTypeView(onNext: () {
                      setState(() => step = 1);
                    }),
                    EnterAmountOfFuelView(onNext: () {
                      // call payment
                    }),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
