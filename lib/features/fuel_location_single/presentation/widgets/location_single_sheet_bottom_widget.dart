import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/enums/pop_up_status.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/core/util/my_functions.dart';
import 'package:avto_24_navigator_package/features/authorization/presentation/blocs/authentication_bloc/authentication_bloc.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/presentation/widgets/available_maps_sheet.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/adaptive_dialog.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/saved_icon_container.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_button.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_scale_animation.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/blocs/fuel_bloc/fuel_bloc.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/blocs/fuel_payment_bloc/fuel_payment_bloc.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/action_sheet.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/appeals_list.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/nav_bar_backgorund.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/payment/payment_present_sheet.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/review/add_review.dart';
import 'package:avto_24_navigator_package/features/list/domain/entities/location_entity.dart';
import 'package:avto_24_navigator_package/features/map/domain/entities/location_entity.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/change_language_bloc/change_language_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:formz/formz.dart';
import 'package:map_launcher/map_launcher.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:share_plus/share_plus.dart';

class FuelLocationSingleSheetBottomWidget extends StatefulWidget {
  final ValueNotifier<int> tabIndex;

  const FuelLocationSingleSheetBottomWidget({
    super.key,
    required this.tabIndex,
  });

  @override
  State<FuelLocationSingleSheetBottomWidget> createState() => _FuelLocationSingleSheetBottomWidgetState();
}

class _FuelLocationSingleSheetBottomWidgetState extends State<FuelLocationSingleSheetBottomWidget> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: BlocConsumer<FuelBloc, FuelSingleState>(
        listenWhen: (o, n) => o.fuelDetailStatus != n.fuelDetailStatus,
        listener: (context, state) {
          if (state.fuelDetail.buyAvailable && state.fuelDetail.id != -1) {
            context.read<FuelPaymentBloc>().add(GetStationColumnsEvent(state.fuelDetail.id));
          }
        },
        buildWhen: (o, n) => o.fuelDetail != n.fuelDetail,
        builder: (context, fuelState) {
          final fuelDetail = fuelState.fuelDetail;
          return Stack(
            children: [
              NavBarBackground(),
              Container(
                padding: EdgeInsets.only(bottom: context.padding.bottom),
                child: Row(
                  children: [
                    SavedUnSaveButton(
                      size: 24,
                      isDisabled: !fuelState.fuelDetailStatus.isSuccess,
                      location: LocationEntity(
                        type: LocationType.FUEL.name,
                        id: fuelDetail.id,
                        name: fuelDetail.name,
                        address: fuelDetail.address,
                        spotsCount: fuelDetail.spotsCount,
                        isOpenNow: fuelDetail.isOpenNow,
                        isOpen_24_7: fuelDetail.isOpen_24_7,
                        latitude: fuelDetail.latitude,
                        longitude: fuelDetail.longitude,
                        logo: fuelDetail.logo,
                        fuels: List.generate(
                          fuelDetail.fuels.length,
                          (index) {
                            return fuelDetail.fuels[index].type;
                          },
                        ),
                        distance: fuelDetail.distance,
                        commonStationId: fuelDetail.commonStationId,
                        legalName: fuelDetail.legalName,
                        isFavorite: fuelDetail.isFavorite,
                      ),
                    ),
                    Expanded(
                      child: BlocListener<FuelPaymentBloc, FuelPaymentState>(
                        listenWhen: (o, n) => o.getTransactionIdStatus != n.getTransactionIdStatus,
                        listener: (context, state) {
                          if (state.getTransactionIdStatus.isFailure) {
                            context.showPopUp(
                              context,
                              PopUpStatus.failure,
                              message: state.getTransactionIdErrorMessage,
                            );
                          }
                        },
                        child: BlocConsumer<FuelPaymentBloc, FuelPaymentState>(
                          buildWhen: (o, n) => o.getStationColumnsStatus != n.getStationColumnsStatus,
                          listenWhen: (o, n) => o.getStationColumnsStatus != n.getStationColumnsStatus,
                          listener: (context, state) {
                            if (state.getStationColumnsStatus.isFailure) {
                              context.showPopUp(
                                context,
                                PopUpStatus.failure,
                                message: state.getStationColumnsErrorMessage,
                              );
                            }
                          },
                          builder: (context, state) {
                            return ValueListenableBuilder(
                                valueListenable: widget.tabIndex,
                                builder: (context, value, child) {
                                  return WButton(
                                    height: 40,
                                    padding: const EdgeInsets.all(8),
                                    borderRadius: 20,
                                    color: AppColors.dodgerBlue,
                                    rippleColor: AppColors.white.withAlpha(30),
                                    isLoading: fuelState.fuelDetailStatus.isInProgress ||
                                        fuelState.fuelDetailStatus.isInitial ||
                                        state.getStationColumnsStatus.isInProgress,
                                    onTap: () async {
                                      if(!fuelState.fuelDetailStatus.isSuccess)return;
                                      try {
                                        final isUnAuthenticated = context.read<AuthenticationBloc>().state.authenticationStatus.isUnAuthenticated;
                                        if (isUnAuthenticated) {
                                          showLoginSheet(
                                            context,
                                            onConfirm: () {
                                              context.read<AuthenticationBloc>().add(CallLoginEvent());
                                            },
                                          );
                                          return;
                                        }
                                        if (value == 1) {
                                          showCupertinoModalBottomSheet(
                                            enableDrag: false,
                                            useRootNavigator: true,
                                            context: context,
                                            builder: (__) => BlocProvider.value(
                                              value: context.read<LanguageBloc>(),
                                              child: Theme(
                                                data: context.theme,
                                                child: AddReviewToCompanyProductPage(
                                                  companyDetail: fuelDetail,
                                                  parentContext: context,
                                                  isCompany: true,
                                                  whenAdded: (review) {},
                                                ),
                                              ),
                                            ),
                                          );
                                          return;
                                        }
                                        if (fuelDetail.buyAvailable && state.columns.isNotEmpty) {
                                          final _sheet = MultiBlocProvider(
                                            providers: [
                                              BlocProvider.value(value: context.read<LanguageBloc>()),
                                              BlocProvider.value(value: context.read<FuelPaymentBloc>()),
                                            ],
                                            child: Theme(
                                              data: context.theme,
                                              child: PaymentPresentSheet(),
                                            ),
                                          );
                                          showCupertinoModalBottomSheet(
                                            context: context,
                                            backgroundColor: AppColors.solitude,
                                            closeProgressThreshold: .7,
                                            useRootNavigator: true,
                                            builder: (ctx) => _sheet,
                                          ).then((value) {
                                            context.read<FuelPaymentBloc>().add(GetStationColumnsEvent(fuelState.fuelDetail.id));
                                          });
                                          return;
                                        }
                                        final maps = await MapLauncher.installedMaps;
                                        final destinationLat = fuelDetail.latitude;
                                        final destinationLong = fuelDetail.longitude;
                                        showModalBottomSheet(
                                          context: context,
                                          backgroundColor: Colors.transparent,
                                          isScrollControlled: true,
                                          useRootNavigator: true,
                                          builder: (ctx) {
                                            return BlocProvider.value(
                                              value: context.read<LanguageBloc>(),
                                              child: AvailableMapsSheet(
                                                availableMaps: maps,
                                                coordinates: Coords(
                                                  double.tryParse(destinationLat) ?? 0,
                                                  double.tryParse(destinationLong) ?? 0,
                                                ),
                                                title: fuelDetail.name,
                                                description: fuelDetail.address,
                                              ),
                                            );
                                          },
                                        );
                                      } catch (e, stackTrace) {
                                        print("$e\n$stackTrace");
                                      }
                                    },
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        const Spacer(),
                                        if (value == 1) ...{
                                          SvgPicture.asset(
                                            package: AppConstants.packageImage,
                                            PackageIcons.star,
                                            colorFilter: const ColorFilter.mode(AppColors.white, BlendMode.srcIn),
                                          ),
                                          const SizedBox(width: 6),
                                        },
                                        Text(
                                          value == 1
                                              ? context.localize(NavigatorLocaleKeys.leave_a_review)
                                              : context.localize(fuelDetail.buyAvailable && state.columns.isNotEmpty
                                                  ? NavigatorLocaleKeys.payment
                                                  : NavigatorLocaleKeys.route),
                                          style: context.textTheme.bodySmall!.copyWith(color: AppColors.white),
                                        ),
                                        const Spacer(),
                                        if (value == 0 && !fuelDetail.buyAvailable || !state.columns.isNotEmpty) ...{
                                          Container(
                                            padding: const EdgeInsets.fromLTRB(6, 4, 8, 4),
                                            decoration: BoxDecoration(
                                              color: AppColors.white.withOpacity(.1),
                                              borderRadius: BorderRadius.circular(16),
                                            ),
                                            child: Row(
                                              children: [
                                                SvgPicture.asset(
                                                  package: AppConstants.packageImage,
                                                  PackageIcons.runner,
                                                  width: 16,
                                                  height: 16,
                                                  colorFilter: const ColorFilter.mode(AppColors.white, BlendMode.srcIn),
                                                ),
                                                const SizedBox(width: 2),
                                                Text(
                                                  context.watchLocalize(MyFunctions.getDistanceValue(), ["${fuelDetail.distance}"]),
                                                  style: context.textTheme.titleMedium?.copyWith(fontSize: 12, color: AppColors.white),
                                                ),
                                              ],
                                            ),
                                          ),
                                        },
                                      ],
                                    ),
                                  );
                                });
                          },
                        ),
                      ),
                    ),
                    WScaleAnimation(
                      onTap: () async {
                        if(!fuelState.fuelDetailStatus.isSuccess)return;
                        final authState = context.read<AuthenticationBloc>().state.authenticationStatus;
                        if (fuelDetail.buyAvailable && context.read<FuelPaymentBloc>().state.columns.isNotEmpty) {
                          showModalBottomSheet(
                            context: context,
                            builder: (ctx) => BlocProvider.value(
                              value: context.read<LanguageBloc>(),
                              child: FuelActionSheet(
                                locationName: fuelDetail.name,
                              ),
                            ),
                          ).then((v) async {
                            if (v is! String) return;
                            if (v == "route") {
                              final maps = await MapLauncher.installedMaps;
                              final destinationLat = fuelDetail.latitude;
                              final destinationLong = fuelDetail.longitude;
                              showModalBottomSheet(
                                context: context,
                                backgroundColor: Colors.transparent,
                                isScrollControlled: true,
                                useRootNavigator: true,
                                builder: (ctx) {
                                  return AvailableMapsSheet(
                                    availableMaps: maps,
                                    coordinates: Coords(
                                      double.tryParse(destinationLat) ?? 0,
                                      double.tryParse(destinationLong) ?? 0,
                                    ),
                                    title: fuelDetail.name,
                                    description: fuelDetail.address,
                                  );
                                },
                              );
                              return;
                            }
                            if (v == "share") {
                              await Share.share('${fuelDetail.name} \nhttps://map.avto-24.uz/en/${fuelDetail.id}');
                              return;
                            }
                            if (v == "appeal") {
                              final authState = context.read<AuthenticationBloc>().state.authenticationStatus;
                              if (authState.isUnAuthenticated) {
                                showLoginSheet(context, onConfirm: () {
                                  context.read<AuthenticationBloc>().add(CallLoginEvent());
                                });
                                return;
                              }
                              showModalBottomSheet(
                                context: context,
                                isScrollControlled: true,
                                enableDrag: true,
                                backgroundColor: Colors.transparent,
                                builder: (ctx) => BlocProvider.value(
                                  value: context.read<LanguageBloc>(),
                                  child: FuelAppealsList(
                                    location: fuelDetail.commonStationId,
                                  ),
                                ),
                              );
                            }
                          });
                          return;
                        }
                        if (authState.isUnAuthenticated) {
                          showLoginSheet(context, onConfirm: () {
                            context.read<AuthenticationBloc>().add(CallLoginEvent());
                          });
                          return;
                        }
                        showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          enableDrag: true,
                          backgroundColor: Colors.transparent,
                          builder: (ctx) => BlocProvider.value(
                            value: context.read<LanguageBloc>(),
                            child: FuelAppealsList(
                              location: fuelState.fuelDetail.commonStationId,
                            ),
                          ),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(12, 20, 16, 18),
                        child: SvgPicture.asset(
                          package: AppConstants.packageImage,
                          PackageIcons.dotsHorizontal,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
