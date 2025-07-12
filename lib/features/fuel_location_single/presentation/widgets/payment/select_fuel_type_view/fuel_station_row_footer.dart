import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';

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
  final void Function({int? index, bool? next}) onChanged;

  const FuelStationRowFooter({super.key, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0).copyWith(
        bottom: context.padding.bottom+16,
      ),
      child: Row(
        children: [
          LocationSingleActionsWrapper(
            onTap: () {
              onChanged(next: false);
            },
            child: SvgPicture.asset(
              PackageIcons.chevronLeftBlack,
              package: AppConstants.packageImage,
              height: 24,
              width: 24,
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
                        child: SelectFuelRowsSheet(onChanged: onChanged),
                      );
                    },
                  );
                },
                child: Row(
                  children: [
                    SvgPicture.asset(PackageIcons.stationWhite,
                        package: AppConstants.packageImage, color: AppColors.limeGreen),
                    const SizedBox(width: 4),
                    Expanded(
                      child: BlocBuilder<FuelPaymentBloc, FuelPaymentState>(
                        builder: (context, state) {
                          return Text(
                            state.column().name,
                            style: context.textTheme.headlineLarge,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          );
                        },
                      ),
                    ),
                    const SizedBox(width: 8),
                    SvgPicture.asset(
                      PackageIcons.list,
                      package: AppConstants.packageImage,
                      color: context.themedColors.cyprusToWhite,
                    ),
                  ],
                ),
              ),
            ),
          ),
          LocationSingleActionsWrapper(
            onTap: () {
              onChanged(next: true);
            },
            child: SvgPicture.asset(
              PackageIcons.chevronRightGrey,
              package: AppConstants.packageImage,
              height: 24,
              width: 24,
              color: context.themedColors.cyprusToWhite,
            ),
          ),
        ],
      ),
    );
  }
}
