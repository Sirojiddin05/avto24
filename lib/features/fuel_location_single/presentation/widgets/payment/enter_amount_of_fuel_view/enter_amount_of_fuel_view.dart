import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/enums/pop_up_status.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_button.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_keyboard_dismisser.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/blocs/fuel_payment_bloc/fuel_payment_bloc.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/payment/enter_amount_of_fuel_view/amount_fields.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/payment/enter_amount_of_fuel_view/amount_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';

class EnterAmountOfFuelView extends StatelessWidget {
  final VoidCallback onNext;

  const EnterAmountOfFuelView({super.key, required this.onNext});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FuelPaymentBloc, FuelPaymentState>(
      builder: (context, state) {
        return SafeArea(
          child: WKeyboardDismisser(
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            state.column.name,
                            style: context.textTheme.headlineSmall?.copyWith(color: AppColors.raven),
                          ),
                          Text(
                            state.columnType.fuel.name,
                            style: context.textTheme.headlineLarge?.copyWith(fontSize: 24),
                          ),
                          const SizedBox(height: 16),
                          AmountIndicator(),
                          const SizedBox(height: 32),
                          Padding(
                            padding: EdgeInsets.only(bottom: context.viewInsets.bottom + 24),
                            child: AmountFields(),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                WButton(
                  isDisabled: state.litre <= 0,
                  isLoading: state.getTransactionIdStatus.isInProgress,
                  onTap: onNext,
                  text: context.localize(NavigatorLocaleKeys.next),
                  margin: EdgeInsets.fromLTRB(16, 16, 16, 4 + context.viewInsets.bottom),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
