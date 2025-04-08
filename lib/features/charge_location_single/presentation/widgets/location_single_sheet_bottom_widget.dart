import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/config/app_icons.dart';
import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/authorization/presentation/blocs/authentication_bloc/authentication_bloc.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/presentation/blocs/charge_location_single_bloc/charge_location_single_bloc.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/presentation/widgets/action_sheet.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/presentation/widgets/not_integrated_bottom_sheet.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/images_asset_bundle_wrapper.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/saved_icon_container.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_button.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_scale_animation.dart';
import 'package:avto_24_navigator_package/features/list/domain/entities/location_entity.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/change_language_bloc/change_language_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LocationSingleSheetBottomWidget extends StatefulWidget {
  final VoidCallback onChargeTap;
  final String? distance;

  const LocationSingleSheetBottomWidget({
    super.key,
    required this.onChargeTap,
    this.distance,
  });

  @override
  State<LocationSingleSheetBottomWidget> createState() => _LocationSingleSheetBottomWidgetState();
}

class _LocationSingleSheetBottomWidgetState extends State<LocationSingleSheetBottomWidget> {
  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: BlocBuilder<ChargeLocationSingleBloc, ChargeLocationSingleState>(
        buildWhen: (o, n) => o.location != n.location,
        builder: (context, state) {
          final isIntegrated = state.location.vendor.integrated;
          return Stack(
            alignment: Alignment.bottomCenter,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    height: 12,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          AppColors.solitude.withOpacity(0),
                          AppColors.solitude,
                        ],
                      ),
                    ),
                  ),
                  Container(
                    height: context.padding.bottom + 50,
                    color: AppColors.solitude,
                  ),
                ],
              ),
              Container(
                padding: EdgeInsets.only(bottom: context.padding.bottom),
                child: AssetBundleWrapper(
                  child: Row(
                    children: [
                      SavedUnSaveButton(
                        size: 24,
                        location: LocationEntity(
                          id: state.location.id,
                          address: state.location.address,
                          distance: state.location.distance,
                          isFavorite: state.location.isFavorite,
                          logo: state.location.vendor.logo,
                          locationName: state.location.name,
                          commonStationId: state.location.commonStationId,
                          connectorsStatus: List.generate(state.allConnectors.length, (index) {
                            return state.allConnectors[index].status;
                          }),
                          maxElectricPowers: List<num>.generate(state.location.chargers.length, (i) {
                            return state.location.chargers[i].maxElectricPower;
                          }).toSet().toList(),
                          chargersCount: state.location.chargers.length,
                        ),
                      ),
                      Expanded(
                        child: WButton(
                          height: 40,
                          padding: const EdgeInsets.all(8),
                          // padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                          borderRadius: 20,
                          color: AppColors.limeGreen,
                          rippleColor: AppColors.white.withAlpha(30),
                          onTap: () {
                            if (isIntegrated) {
                              widget.onChargeTap();
                            } else {
                              showModalBottomSheet(
                                context: context,
                                useRootNavigator: true,
                                isScrollControlled: true,
                                backgroundColor: Colors.transparent,
                                builder: (BuildContext context) => BlocProvider.value(
                                  value: context.read<LanguageBloc>(),
                                  child: NotIntegratedBottomSheet(
                                    locationName: state.location.name,
                                    locationAddress: state.location.address,
                                    distance: state.location.distance.toString(),
                                    vendorLogo: state.location.vendor.logo,
                                    vendorName: state.location.vendor.name,
                                    organizationName: state.location.vendor.organizationName,
                                    appStoreUrl: state.location.vendor.appStoreUrl,
                                    playMarketUrl: state.location.vendor.playMarketUrl,
                                    appName: state.location.vendor.appName,
                                  ),
                                ),
                              );
                            }
                          },
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SvgPicture.asset(AppIcons.stationWhite),
                              const SizedBox(width: 6),
                              Text(
                                context.localize(NavigatorLocaleKeys.charge),
                                style: context.textTheme.bodySmall!.copyWith(color: AppColors.white),
                              ),
                            ],
                          ),
                        ),
                      ),
                      WScaleAnimation(
                        onTap: () {
                          showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            backgroundColor: Colors.transparent,
                            barrierColor: Colors.black.withOpacity(.52),
                            builder: (ctx) {
                              return MultiBlocProvider(
                                providers: [
                                  BlocProvider.value(value: context.read<AuthenticationBloc>()),
                                  BlocProvider.value(value: context.read<LanguageBloc>()),
                                ],
                                child: ActionSheet(
                                  location: state.location,
                                ),
                              );
                            },
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(12, 20, 16, 20),
                          child: SvgPicture.asset(
                            AppIcons.dotsHorizontal,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
