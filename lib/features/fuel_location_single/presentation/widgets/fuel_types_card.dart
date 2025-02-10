import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/theme_switcher_bloc/theme_switcher_bloc.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/change_language_bloc/change_language_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/config/app_icons.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/authorization/presentation/blocs/authentication_bloc/authentication_bloc.dart';
import 'package:avto_24_navigator_package/features/authorization/presentation/pages/sign_in.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/presentation/widgets/location_single_card_wrapper.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/adaptive_dialog.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_button.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/changed_fuel_data_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/map_station_detail_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/blocs/fuel_bloc/fuel_bloc.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/review/fuel_type_item.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/send_fuel_price_bottomsheet.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

class FuelTypesCard extends StatelessWidget {
  final FuelLocationSingleEntity fuelDetail;
  final FuelBloc fuelBloc;
  final List<ChangedFuelDataEntity> changedFuels;
  final bool isAllowedToVote;
  final int stationId;

  const FuelTypesCard({
    super.key,
    required this.fuelDetail,
    required this.fuelBloc,
    required this.changedFuels,
    required this.stationId,
    required this.isAllowedToVote,
  });

  @override
  Widget build(BuildContext context) {
    return LocationSingleCardWrapper(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 6, 0, 0),
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            separatorBuilder: (context, index) => const Divider(height: 1, indent: 44),
            itemCount: fuelDetail.fuels.length,
            itemBuilder: (context, index) {
              return FuelTypeItem(
                // notAvailable: index == 2,
                // cheapestOne: index == 0,
                fuelsEntity: fuelDetail.fuels[index],
              );
            },
          ),
          // if(isAllowedToVote)...{
          WButton(
            onTap: () {
              final isAuthed = context
                  .read<AuthenticationBloc>()
                  .state
                  .authenticationStatus
                  .isAuthenticated;
              if (isAuthed) {
                showCupertinoModalBottomSheet(
                  backgroundColor: AppColors.white,
                  context: context,
                  builder: (_) =>
                      BlocProvider.value(
                        value: context.read<LanguageBloc>(),
                        child: Theme(
                          data: context.theme,
                          child: SendFuelPriceBottomSheet(
                            fuelDetail: fuelDetail,
                            fuelBloc: fuelBloc,
                            changedFuels: changedFuels,
                            stationId: stationId,
                          ),
                        ),
                      ),
                );
              } else {
                showLoginSheet(
                  context,
                  onConfirm: () {
                    context.read<AuthenticationBloc>().add(CallLoginEvent());

                    // Navigator.of(context).push(
                    //   MaterialPageRoute(
                    //     builder: (ctx) => MultiBlocProvider(
                    //       providers: [
                    //         BlocProvider.value(value: context.read<ThemeSwitcherBloc>()),
                    //         BlocProvider.value(value: context.read<AuthenticationBloc>()),
                    //       ],
                    //       child: Theme(
                    //         data: context.theme,
                    //         child: const SignInPage(),
                    //       ),
                    //     ),
                    //   ),
                    // );
                  },
                );
              }
            },
            color: AppColors.solitude,
            rippleColor: AppColors.cyprusRipple30,
            borderRadius: 8,
            margin: const EdgeInsets.fromLTRB(16, 10, 16, 16),
            padding: const EdgeInsets.all(10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(AppIcons.send),
                const SizedBox(width: 6),
                Text(
                  context.localize(NavigatorLocaleKeys.send_price),
                  style: context.textTheme.bodySmall,
                ),
              ],
            ),
          ),

          // }
        ],
      ),
    );
  }
}
