import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/config/app_icons.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/presentation/widgets/location_single_actions_wrapper.dart'
    show LocationSingleActionsWrapper;
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/blocs/fuel_payment_bloc/fuel_payment_bloc.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/payment/select_fuel_type_view/select_fuel_rows_sheet.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/change_language_bloc/change_language_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class FuelStationRowFooter extends StatelessWidget {
  const FuelStationRowFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FuelPaymentBloc, FuelPaymentState>(
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              LocationSingleActionsWrapper(
                onTap: () {
                  if (state.currentColumn == 1) {
                    context.read<FuelPaymentBloc>().add(ChangeCurrentRowEvent(5));
                  } else {
                    context.read<FuelPaymentBloc>().add(ChangeCurrentRowEvent(state.currentColumn - 1));
                  }
                },
                child: SvgPicture.asset(
                  AppIcons.chevronLeftBlack,
                  color: context.themedColors.cyprusToWhite,
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: LocationSingleActionsWrapper(
                    onTap: () async {
                      showModalBottomSheet(
                        context: context,
                        backgroundColor: Colors.transparent,
                        builder: (ctx) {
                          return MultiBlocProvider(
                            providers: [
                              BlocProvider.value(value: context.read<FuelPaymentBloc>()),
                              BlocProvider.value(value: context.read<LanguageBloc>()),
                            ],
                            child: SelectFuelRowsSheet(),
                          );
                        },
                      );
                    },
                    child: Row(
                      children: [
                        SvgPicture.asset(AppIcons.stationWhite, color: AppColors.limeGreen),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            "Kolonka №${state.currentColumn}",
                            style: context.textTheme.headlineLarge,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 8),
                        SvgPicture.asset(
                          AppIcons.list,
                          color: context.themedColors.cyprusToWhite,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              LocationSingleActionsWrapper(
                onTap: () {
                  if (state.currentColumn == 5) {
                    context.read<FuelPaymentBloc>().add(ChangeCurrentRowEvent(1));
                  } else {
                    context.read<FuelPaymentBloc>().add(ChangeCurrentRowEvent(state.currentColumn + 1));
                  }
                },
                child: SvgPicture.asset(
                  AppIcons.chevronRightGrey,
                  height: 24,
                  width: 24,
                  color: context.themedColors.cyprusToWhite,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
