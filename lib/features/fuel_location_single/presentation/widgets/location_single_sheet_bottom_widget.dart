import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/enums/pop_up_status.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/authorization/presentation/blocs/authentication_bloc/authentication_bloc.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/presentation/widgets/available_maps_sheet.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/adaptive_dialog.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/no_auth_sheet.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/saved_icon_container.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_button.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_scale_animation.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/map_station_detail_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/blocs/fuel_bloc/fuel_bloc.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/blocs/fuel_payment_bloc/fuel_payment_bloc.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/action_sheet.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/appeals_list.dart';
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

class FuelLocationSingleSheetBottomWidget extends StatefulWidget {
  final String? distance;
  final ValueNotifier<int> tabIndex;
  final FuelLocationSingleEntity companyDetail;
  final FuelBloc fuelBloc;

  const FuelLocationSingleSheetBottomWidget({
    super.key,
    this.distance,
    required this.tabIndex,
    required this.fuelBloc,
    required this.companyDetail,
  });

  @override
  State<FuelLocationSingleSheetBottomWidget> createState() => _FuelLocationSingleSheetBottomWidgetState();
}

class _FuelLocationSingleSheetBottomWidgetState extends State<FuelLocationSingleSheetBottomWidget> {
  late ValueNotifier<int> buttonState;

  @override
  void initState() {
    super.initState();
    buttonState = ValueNotifier(0);
    widget.tabIndex.addListener(() {
      buttonState.value = widget.tabIndex.value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Builder(builder: (context) {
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
            return Stack(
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
                      width: double.infinity,
                      color: AppColors.solitude,
                    ),
                  ],
                ),
                Container(
                  padding: EdgeInsets.only(bottom: context.padding.bottom),
                  child: Row(
                    children: [
                      SavedUnSaveButton(
                        size: 24,
                        location: LocationEntity(
                          type: LocationType.FUEL.name,
                          id: widget.companyDetail.id,
                          name: widget.companyDetail.name,
                          address: widget.companyDetail.address,
                          spotsCount: widget.companyDetail.spotsCount,
                          isOpenNow: widget.companyDetail.isOpenNow,
                          isOpen_24_7: widget.companyDetail.isOpen_24_7,
                          latitude: widget.companyDetail.latitude,
                          longitude: widget.companyDetail.longitude,
                          logo: widget.companyDetail.logo,
                          fuels: List.generate(
                            widget.companyDetail.fuels.length,
                            (index) {
                              return widget.companyDetail.fuels[index].type;
                            },
                          ),
                          distance: widget.companyDetail.distance,
                          commonStationId: widget.companyDetail.commonStationId,
                          legalName: widget.companyDetail.legalName,
                          isFavorite: widget.companyDetail.isFavorite,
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
                              // if (state.columns.isNotEmpty) {
                              //   showCupertinoModalBottomSheet(
                              //     context: context,
                              //     backgroundColor: AppColors.solitude,
                              //     // isScrollControlled: true,
                              //     closeProgressThreshold: .7,
                              //     useRootNavigator: true,
                              //     builder: (ctx) => MultiBlocProvider(
                              //       providers: [
                              //         BlocProvider.value(value: context.read<LanguageBloc>()),
                              //         BlocProvider.value(value: context.read<FuelPaymentBloc>()),
                              //       ],
                              //       child: Theme(
                              //         data: context.theme,
                              //         child: PaymentPresentSheet(),
                              //       ),
                              //     ),
                              //   );
                              //   return;
                              // }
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
                                  valueListenable: buttonState,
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
                                        try {
                                          final maps = await MapLauncher.installedMaps;
                                          final destinationLat = widget.companyDetail.latitude;
                                          final destinationLong = widget.companyDetail.longitude;
                                          if (!context
                                              .read<AuthenticationBloc>()
                                              .state
                                              .authenticationStatus
                                              .isAuthenticated) {
                                            showModalBottomSheet(
                                              context: context,
                                              builder: (ctx) => BlocProvider.value(
                                                value: context.read<LanguageBloc>(),
                                                child: NoAuthSheet(
                                                  ctx,
                                                  onConfirm: () {
                                                    context.read<AuthenticationBloc>().add(CallLoginEvent());
                                                    // Navigator.of(context).push(
                                                    //   MaterialPageRoute(
                                                    //     builder: (_) => MultiBlocProvider(
                                                    //       providers: [
                                                    //         BlocProvider.value(
                                                    //             value: context.read<ThemeSwitcherBloc>()),
                                                    //       ],
                                                    //       child: SignInPage(),
                                                    //     ),
                                                    //   ),
                                                    // );
                                                  },
                                                ),
                                              ),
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
                                                    companyDetail: widget.companyDetail,
                                                    parentContext: context,
                                                    isCompany: true,
                                                    whenAdded: (review) {},
                                                  ),
                                                ),
                                              ),
                                            );
                                          } else if (widget.companyDetail.buyAvailable && state.columns.isNotEmpty) {
                                            showCupertinoModalBottomSheet(
                                              context: context,
                                              backgroundColor: AppColors.solitude,
                                              // isScrollControlled: true,
                                              closeProgressThreshold: .7,
                                              useRootNavigator: true,
                                              builder: (ctx) => MultiBlocProvider(
                                                providers: [
                                                  BlocProvider.value(value: context.read<LanguageBloc>()),
                                                  BlocProvider.value(value: context.read<FuelPaymentBloc>()),
                                                ],
                                                child: Theme(
                                                  data: context.theme,
                                                  child: PaymentPresentSheet(),
                                                ),
                                              ),
                                            ).then((value) {
                                              context
                                                  .read<FuelPaymentBloc>()
                                                  .add(GetStationColumnsEvent(fuelState.fuelDetail.id));
                                            });
                                          } else {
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
                                                    title: widget.companyDetail.name,
                                                    description: widget.companyDetail.address,
                                                  ),
                                                );
                                              },
                                            );
                                          }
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
                                              AppIcons.star,
                                              colorFilter: const ColorFilter.mode(AppColors.white, BlendMode.srcIn),
                                            ),
                                            const SizedBox(width: 6),
                                          },
                                          Text(
                                            value == 1
                                                ? context.localize(NavigatorLocaleKeys.leave_a_review)
                                                : context.localize(
                                                    widget.companyDetail.buyAvailable && state.columns.isNotEmpty
                                                        ? NavigatorLocaleKeys.payment
                                                        : NavigatorLocaleKeys.route),
                                            style: context.textTheme.bodySmall!.copyWith(color: AppColors.white),
                                          ),
                                          const Spacer(),
                                          if (value == 0 && !widget.companyDetail.buyAvailable ||
                                              !state.columns.isNotEmpty) ...{
                                            Container(
                                              padding: const EdgeInsets.fromLTRB(6, 4, 8, 4),
                                              decoration: BoxDecoration(
                                                color: AppColors.white.withOpacity(.1),
                                                borderRadius: BorderRadius.circular(16),
                                              ),
                                              child: Row(
                                                children: [
                                                  SvgPicture.asset(
                                                    AppIcons.runner,
                                                    width: 16,
                                                    height: 16,
                                                    colorFilter:
                                                        const ColorFilter.mode(AppColors.white, BlendMode.srcIn),
                                                  ),
                                                  const SizedBox(width: 2),
                                                  Text(
                                                    widget.distance ?? '',
                                                    style: context.textTheme.titleMedium
                                                        ?.copyWith(fontSize: 12, color: AppColors.white),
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
                          if (widget.companyDetail.buyAvailable &&
                              context.read<FuelPaymentBloc>().state.columns.isNotEmpty) {
                            showModalBottomSheet(
                              context: context,
                              builder: (ctx) => BlocProvider.value(
                                value: context.read<LanguageBloc>(),
                                child: FuelActionSheet(
                                  fuelDetail: fuelState.fuelDetail,
                                ),
                              ),
                            );
                          } else {
                            if (context.read<AuthenticationBloc>().state.authenticationStatus.isAuthenticated) {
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
                            } else {
                              showLoginSheet(context, onConfirm: () {
                                context.read<AuthenticationBloc>().add(CallLoginEvent());
                                // Navigator.of(context).push(MaterialPageRoute(
                                //   builder: (ctx) => MultiBlocProvider(
                                //     providers: [
                                //       BlocProvider.value(value: context.read<ThemeSwitcherBloc>()),
                                //       BlocProvider.value(value: context.read<AuthenticationBloc>()),
                                //     ],
                                //     child: Theme(data: context.theme, child: const SignInPage()),
                                //   ),
                                // ));
                              });
                            }
                          }
                        },
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(12, 20, 16, 18),
                          child: SvgPicture.asset(
                            AppIcons.dotsHorizontal,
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
    });
  }
}
