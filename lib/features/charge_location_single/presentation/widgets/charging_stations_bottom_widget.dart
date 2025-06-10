import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/presentation/blocs/charge_location_single_bloc/charge_location_single_bloc.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/presentation/widgets/location_single_actions_wrapper.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/presentation/widgets/select_station_sheet.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/change_language_bloc/change_language_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ChargingStationsBottomWidget extends StatelessWidget {
  const ChargingStationsBottomWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        16,
        0,
        16,
        context.padding.bottom + 16,
      ),
      child: BlocBuilder<ChargeLocationSingleBloc, ChargeLocationSingleState>(
        // buildWhen: (o, n) => o.selectedStationIndex != n.selectedStationIndex,
        builder: (context, state) {
          return Row(
            children: [
              if (!(state.location.chargers.length > 1 && state.selectedStationIndex == 0)) ...{
                LocationSingleActionsWrapper(
                  onTap: () {
                    if (state.selectedStationIndex != 0) {
                      context
                          .read<ChargeLocationSingleBloc>()
                          .add(ChangeSelectedStationIndex(state.selectedStationIndex - 1));
                    }
                  },
                  child: SvgPicture.asset(
                    AppConstants.icons.chevronLeftBlack,
                    package: AppConstants.packageImage,
                    color: context.themedColors.cyprusToWhite,
                  ),
                ),
              },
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
                              BlocProvider.value(value: BlocProvider.of<ChargeLocationSingleBloc>(context)),
                              BlocProvider.value(value: context.read<LanguageBloc>()),
                            ],
                            child: const SelectStationSheet(),
                          );
                        },
                      );
                    },
                    child: Row(
                      children: [
                        SvgPicture.asset(
                            package: AppConstants.packageImage,
                            AppConstants.icons.stationWhite,
                            color: AppColors.limeGreen),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            getStationTitle(state, context),
                            style: context.textTheme.headlineLarge,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 8),
                        SvgPicture.asset(
                          package: AppConstants.packageImage,
                          AppConstants.icons.list,
                          color: context.themedColors.cyprusToWhite,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              if (!(state.location.chargers.length > 1 &&
                  state.selectedStationIndex == (state.location.chargers.length - 1))) ...{
                LocationSingleActionsWrapper(
                  onTap: () {
                    if (state.selectedStationIndex != (state.location.chargers.length - 1)) {
                      context
                          .read<ChargeLocationSingleBloc>()
                          .add(ChangeSelectedStationIndex(state.selectedStationIndex + 1));
                    }
                  },
                  child: SvgPicture.asset(
                    package: AppConstants.packageImage,
                    AppConstants.icons.chevronRightGrey,
                    height: 24,
                    width: 24,
                    color: context.themedColors.cyprusToWhite,
                  ),
                ),
              }
            ],
          );
        },
      ),
    );
  }

  String getStationTitle(ChargeLocationSingleState state, BuildContext context) {
    final station = state.location.chargers[state.selectedStationIndex];
    final maxPower = state.location.chargers[state.selectedStationIndex].maxElectricPower;
    if (maxPower > 0) {
      return '${station.name}($maxPower ${context.localize(NavigatorLocaleKeys.kW)})';
    }
    return station.name;
  }
}
