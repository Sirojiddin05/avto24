import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:i_watt_app/core/config/app_colors.dart';
import 'package:i_watt_app/core/config/app_icons.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/blocs/charge_location_single_bloc/charge_location_single_bloc.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/widgets/action_sheet.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/widgets/not_integrated_bottom_sheet.dart';
import 'package:i_watt_app/features/common/presentation/widgets/saved_icon_container.dart';
import 'package:i_watt_app/features/common/presentation/widgets/w_button.dart';
import 'package:i_watt_app/features/common/presentation/widgets/w_scale_animation.dart';
import 'package:i_watt_app/features/list/domain/entities/charge_location_entity.dart';
import 'package:i_watt_app/generated/locale_keys.g.dart';

class LocationSingleSheetBottomWidget extends StatefulWidget {
  final VoidCallback onChargeTap;
  final String? distance;
  final TabController? tabController;

  const LocationSingleSheetBottomWidget({
    super.key,
    required this.onChargeTap,
    this.distance,
    this.tabController,
  });

  @override
  State<LocationSingleSheetBottomWidget> createState() =>
      _LocationSingleSheetBottomWidgetState();
}

class _LocationSingleSheetBottomWidgetState
    extends State<LocationSingleSheetBottomWidget> {
  late ValueNotifier<int> buttonState;

  @override
  void initState() {
    super.initState();
    buttonState = ValueNotifier(0);
    if (widget.tabController != null) {
      widget.tabController!.addListener(() {
        buttonState.value = widget.tabController!.index;
      });
    }
  }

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
          return Container(
            padding: EdgeInsets.only(bottom: context.padding.bottom),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [
                  ...(List.generate(
                      10, (index) => context.colorScheme.background)),
                  context.colorScheme.background.withOpacity(.9),
                  context.colorScheme.background.withOpacity(.7),
                  context.colorScheme.background.withOpacity(.5),
                  context.colorScheme.background.withOpacity(.3),
                  context.colorScheme.background.withOpacity(.1),
                  context.colorScheme.background.withOpacity(0),
                ],
              ),
            ),
            child: Row(
              children: [
                SavedUnSaveButton(
                  size: 24,
                  location: ChargeLocationEntity(
                    id: state.location.id,
                    address: state.location.address,
                    distance: state.location.distance,
                    isFavorite: state.location.isFavorite,
                    logo: state.location.vendor.logo,
                    locationName: state.location.name,
                  ),
                ),
                Expanded(
                  child: ValueListenableBuilder(
                      valueListenable: buttonState,
                      builder: (context, value, child) {
                        return WButton(
                          height: 40,
                          padding: const EdgeInsets.all(8),
                          borderRadius: 20,
                          color: AppColors.dodgerBlue,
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
                                builder: (BuildContext context) =>
                                    NotIntegratedBottomSheet(
                                  locationName: state.location.name,
                                  locationAddress: state.location.address,
                                  distance: state.location.distance.toString(),
                                  vendorLogo: state.location.vendor.logo,
                                  vendorName: state.location.vendor.name,
                                  organizationName:
                                      state.location.vendor.organizationName,
                                  appStoreUrl:
                                      state.location.vendor.appStoreUrl,
                                  playMarketUrl:
                                      state.location.vendor.playMarketUrl,
                                  appName: state.location.vendor.appName,
                                ),
                              );
                            }
                          },
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Spacer(),
                              SvgPicture.asset(
                                value == 1 ? AppIcons.star : AppIcons.route,
                                colorFilter: const ColorFilter.mode(
                                    AppColors.white, BlendMode.srcIn),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                value == 1
                                    ? "Sharh qoldirish"
                                    : LocaleKeys.route.tr(),
                                style: context.textTheme.bodySmall!
                                    .copyWith(color: AppColors.white),
                              ),
                              const Spacer(),
                              if (value == 0) ...{
                                Container(
                                  padding:
                                      const EdgeInsets.fromLTRB(6, 4, 8, 4),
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
                                        colorFilter: const ColorFilter.mode(
                                            AppColors.white, BlendMode.srcIn),
                                      ),
                                      const SizedBox(width: 2),
                                      Text(
                                        widget.distance ?? '',
                                        style: context.textTheme.titleMedium
                                            ?.copyWith(
                                                fontSize: 12,
                                                color: AppColors.white),
                                      ),
                                    ],
                                  ),
                                ),
                              },
                            ],
                          ),
                        );
                      }),
                ),
                WScaleAnimation(
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      barrierColor: Colors.black.withOpacity(.52),
                      builder: (context) {
                        return ActionSheet(
                          location: state.location,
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
          );
        },
      ),
    );
  }
}
