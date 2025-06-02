import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_button.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/blocs/fuel_payment_bloc/fuel_payment_bloc.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/payment/enter_amount_of_fuel_view/amount_fields.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/payment/enter_amount_of_fuel_view/amount_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';

class EnterAmountOfFuelView extends StatelessWidget {
  const EnterAmountOfFuelView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                BlocBuilder<FuelPaymentBloc, FuelPaymentState>(
                  buildWhen: (o, n) => o.selectedColumnIndex != n.selectedColumnIndex,
                  builder: (context, state) {
                    return Text(
                      state.column(true).name,
                      style: context.textTheme.headlineSmall?.copyWith(color: AppColors.raven),
                    );
                  },
                ),
                BlocBuilder<FuelPaymentBloc, FuelPaymentState>(
                  buildWhen: (o, n) => o.columnType != n.columnType,
                  builder: (context, state) {
                    return Text(
                      state.columnType.fuel.name,
                      style: context.textTheme.headlineLarge?.copyWith(fontSize: 24),
                    );
                  },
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
        BlocBuilder<FuelPaymentBloc, FuelPaymentState>(
          buildWhen: (o, n) {
            final isLitreChanged = o.litre != n.litre;
            final isStatusChanged = o.getTransactionIdStatus != n.getTransactionIdStatus;
            return isLitreChanged || isStatusChanged;
          },
          builder: (context, state) {
            return WButton(
              isDisabled: state.litre <= 0,
              isLoading: state.getTransactionIdStatus.isInProgress,
              onTap: () {
                context.read<FuelPaymentBloc>().add(GetTransactionIdEvent(onSuccess: (result) {
                  if (result) Navigator.pop(context);
                }));
              },
              text: context.localize(NavigatorLocaleKeys.next),
              margin: EdgeInsets.fromLTRB(
                16,
                0,
                16,
                4 + context.viewInsets.bottom + context.padding.bottom,
              ),
            );
          },
        )
      ],
    );
  }
}
