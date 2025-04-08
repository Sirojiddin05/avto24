import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/config/app_icons.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/core/util/my_functions.dart';
import 'package:avto_24_navigator_package/features/charging_processes/domain/entities/charging_process_entity.dart';
import 'package:avto_24_navigator_package/features/charging_processes/presentation/pages/charging_process_sheet.dart';
import 'package:avto_24_navigator_package/features/charging_processes/presentation/widgets/charging_car_animation_widget.dart';
import 'package:avto_24_navigator_package/features/charging_processes/presentation/widgets/icon_data_row.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/theme_switcher_bloc/theme_switcher_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_custom_tappable_button.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

class ChargingCarDataWidget extends StatefulWidget {
  final ChargingProcessEntity process;

  const ChargingCarDataWidget({
    super.key,
    required this.process,
  });

  @override
  State<ChargingCarDataWidget> createState() => _ChargingCarDataWidgetState();
}

class _ChargingCarDataWidgetState extends State<ChargingCarDataWidget> {
  final List<String> iconData = [
    AppIcons.timerYellow,
    AppIcons.batteryChargeMinimalistic,
    AppIcons.flash,
    AppIcons.billCheck,
    AppIcons.parking,
  ];

  @override
  Widget build(BuildContext context) {
    return WCustomTappableButton(
      onTap: () {
        showCupertinoModalBottomSheet(
          context: context,
          useRootNavigator: true,
          builder: (ctx) {
            return ChargingProcessSheet(
              connector: widget.process.connector,
            );
          },
        );
      },
      borderRadius: BorderRadius.circular(12),
      rippleColor: AppColors.cyprusRipple30,
      child: Stack(
        children: [
          BlocBuilder<ThemeSwitcherBloc, ThemeSwitcherState>(
            builder: (context, state) {
              return Container(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: state.appTheme.isDark ? null : Border.all(color: AppColors.dividerSolitude),
                  color: context.colorScheme.primaryContainer,
                  boxShadow: state.appTheme.isDark
                      ? []
                      : [
                          BoxShadow(
                            color: AppColors.baliHai.withOpacity(.16),
                            spreadRadius: 0,
                            blurRadius: 32,
                            offset: const Offset(0, 6),
                          )
                        ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SvgPicture.asset(
                          AppIcons.plugRight,
                          color: getPlugIconColor(),
                          width: 16,
                          height: 16,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            getTitleText(context),
                            style: context.textTheme.headlineLarge,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          getSubtitleText(context),
                          style: context.textTheme.titleLarge!.copyWith(color: AppColors.taxBreak),
                        ),
                        if (widget.process.freeParkingMinutes != -1) ...{
                          Text(
                            ' ${getTime()}',
                            style: context.textTheme.titleMedium!.copyWith(
                              color: !widget.process.isPayedParkingStarted ? AppColors.amaranth : null,
                            ),
                          ),
                        }
                      ],
                    ),
                    const SizedBox(height: 16),
                    Divider(height: 1, thickness: 1, color: context.theme.dividerColor),
                    const SizedBox(height: 8),
                    IconDataRow(
                      icon: AppIcons.timerYellow,
                      value: widget.process.estimatedTime,
                    ),
                    const SizedBox(height: 10),
                    IconDataRow(
                      icon: AppIcons.batteryChargeMinimalistic,
                      value: "${widget.process.consumedKwh} ${context.localize(NavigatorLocaleKeys.kW)}",
                    ),
                    const SizedBox(height: 10),
                    IconDataRow(
                      icon: AppIcons.flash,
                      value: "${widget.process.currentKwh} ${context.localize(NavigatorLocaleKeys.kW)}",
                    ),
                    const SizedBox(height: 10),
                    IconDataRow(
                      icon: AppIcons.billCheck,
                      value: '${widget.process.money} UZS',
                    ),
                    const SizedBox(height: 10),
                    IconDataRow(
                      icon: AppIcons.parking,
                      value: '${widget.process.payedParkingPrice} UZS',
                    ),
                  ],
                ),
              );
            },
          ),
          Positioned(
            right: 0,
            top: 106,
            bottom: 24,
            child: ChargingCarAnimationWidget(
              percentage: widget.process.batteryPercent,
              carScale: 1,
              batteryScale: 1,
              fontSize: 26,
              percentageFontWeight: FontWeight.w800,
              percentageSignFontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }

  Color getPlugIconColor() {
    if (widget.process.freeParkingMinutes != -1 || widget.process.batteryPercent == -1) {
      return AppColors.brightSun;
    }
    return AppColors.limeGreen;
  }

  String getTitleText(BuildContext context) {
    if (widget.process.freeParkingMinutes != -1 && widget.process.freeParkingMinutes != 0) {
      return context.localize(NavigatorLocaleKeys.pause);
    } else if (widget.process.batteryPercent == -1) {
      return context.localize(NavigatorLocaleKeys.charging_is_starting);
    } else if (widget.process.batteryPercent == 100) {
      return context.localize(NavigatorLocaleKeys.charging_is_ended);
    }
    return context.localize(NavigatorLocaleKeys.charging);
  }

  String getSubtitleText(BuildContext context) {
    if (widget.process.freeParkingMinutes != -1) {
      return context.localize(MyFunctions.getParkingTitle(widget.process.isPayedParkingStarted));
    } else {
      return widget.process.locationName;
    }
  }

  String getTime() {
    if (widget.process.isPayedParkingStarted) {
      return MyFunctions.getFormattedTimerTime(widget.process.payedParkingLasts);
    }
    return MyFunctions.getFormattedTimerTime(widget.process.payedParkingWillStartAfter);
  }
}
