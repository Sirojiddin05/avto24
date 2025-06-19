import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/config/app_constants.dart';
import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/enums/charging_process_status.dart';
import 'package:avto_24_navigator_package/core/util/enums/pop_up_status.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/core/util/my_functions.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/domain/entities/connector_entity.dart';
import 'package:avto_24_navigator_package/features/charging_processes/domain/entities/charging_process_entity.dart';
import 'package:avto_24_navigator_package/features/charging_processes/presentation/bloc/charging_process_bloc/charging_process_bloc.dart';
import 'package:avto_24_navigator_package/features/charging_processes/presentation/widgets/charger_info_w.dart';
import 'package:avto_24_navigator_package/features/charging_processes/presentation/widgets/charging_car_animation_widget.dart';
import 'package:avto_24_navigator_package/features/charging_processes/presentation/widgets/grid_Info_cards_widget.dart';
import 'package:avto_24_navigator_package/features/charging_processes/presentation/widgets/max_power_and_price_widget.dart';
import 'package:avto_24_navigator_package/features/charging_processes/presentation/widgets/parking_card.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/theme_switcher_bloc/theme_switcher_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/adaptive_dialog.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/common_loader_dialog.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/info_container.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/present_sheet_header.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/shimmer_loader.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_button.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/change_language_bloc/change_language_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:formz/formz.dart';

class ChargingProcessSheet extends StatefulWidget {
  final ConnectorEntity connector;

  const ChargingProcessSheet({super.key, required this.connector});

  @override
  State<ChargingProcessSheet> createState() => _ChargingProcessSheetState();
}

class _ChargingProcessSheetState extends State<ChargingProcessSheet> {
  late final int processIndex;

  @override
  void initState() {
    super.initState();
    final processes = context.read<ChargingProcessBloc>().state.processes;
    for (int i = 0; i < processes.length; i++) {
      final process = processes[i];
      if (process.connector.id == widget.connector.id) {
        processIndex = i;
        break;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Shimmer(
      child: Container(
        color: context.theme.scaffoldBackgroundColor,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            PresentSheetHeader(
              title: context.localize(NavigatorLocaleKeys.charging_processes_singular),
              titleFotSize: 18,
              paddingOfCloseIcon: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              onCloseTap: () {
                Navigator.pop(context);
              },
            ),
            Divider(color: context.theme.dividerColor, thickness: 1, height: 1),
            const SizedBox(height: 16),
            Expanded(
              child: BlocConsumer<ChargingProcessBloc, ChargingProcessState>(
                listenWhen: (o, n) {
                  return o.stopProcessStatus != n.stopProcessStatus;
                },
                listener: (ctx, state) {
                  if (state.stopProcessStatus.isFailure) {
                    Navigator.pop(ctx);
                    context.showPopUp(
                      context,
                      PopUpStatus.failure,
                      // bloc send 2 key in 1 value
                      message: context.read<LanguageBloc>().getSplitErrorMessage(state.stopProcessErrorMessage),
                    );
                  } else if (state.stopProcessStatus.isInProgress) {
                    showCommonLoaderDialog(ctx);
                  } else if (state.stopProcessStatus.isSuccess) {
                    Navigator.pop(ctx);
                  }
                },
                builder: (context, state) {
                  if (state.processes.isEmpty || state.processes[processIndex].connector.id != widget.connector.id) {
                    return const SizedBox.shrink();
                  }
                  final process = state.processes[processIndex];
                  return Column(
                    children: [
                      MaxPowerAndPriceWidget(
                        maxPower: process.connector.maxElectricPower.toString(),
                        price: MyFunctions.formatNumber(
                          process.connector.price.toString().split('.').first,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ChargerInfoWidget(
                        address: process.locationName,
                        cost: MyFunctions.formatNumber(
                          process.connector.parkingPrice.toString().split('.').first,
                        ),
                      ),
                      Expanded(
                        child: BlocBuilder<ThemeSwitcherBloc, ThemeSwitcherState>(
                          builder: (context, themeState) {
                            return Container(
                              margin: const EdgeInsets.only(top: 16),
                              decoration: BoxDecoration(
                                color: context.colorScheme.primaryContainer,
                                borderRadius: const BorderRadius.only(
                                  topRight: Radius.circular(16),
                                  topLeft: Radius.circular(16),
                                ),
                                boxShadow: themeState.appTheme.isDark
                                    ? []
                                    : [
                                        BoxShadow(
                                          color: AppColors.baliHai.withOpacity(0.12),
                                          blurRadius: 32,
                                          offset: const Offset(0, -6),
                                        )
                                      ],
                              ),
                              child: Column(
                                children: [
                                  Expanded(
                                    child: NotificationListener(
                                      onNotification: (OverscrollIndicatorNotification notification) {
                                        notification.disallowIndicator();
                                        return false;
                                      },
                                      child: SingleChildScrollView(
                                        child: Column(
                                          children: [
                                            const SizedBox(height: 20),
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                SvgPicture.asset(
                                                  PackageIcons.plugRight,
                                                  package: AppConstants.packageImage,
                                                  width: 16,
                                                  height: 16,
                                                  color: process.batteryPercent == -1
                                                      ? AppColors.brightSun
                                                      : AppColors.limeGreen,
                                                ),
                                                const SizedBox(width: 4),
                                                Text(
                                                  getTitleText(process, context),
                                                  style: context.textTheme.headlineLarge!.copyWith(fontSize: 18),
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 4),
                                            // if(meterValue.vin)...{
                                            //   Text("VIN: 1HGCM82633A004352", style: context.textTheme.titleLarge!.copyWith(color: taxBreak)),
                                            //
                                            // }
                                            const SizedBox(height: 40),
                                            ChargingCarAnimationWidget(
                                              percentage: process.batteryPercent,
                                            ),
                                            const SizedBox(height: 20),
                                            GridInfoCardsWidget(
                                              currentPower:
                                                  '${process.currentKwh} ${context.localize(NavigatorLocaleKeys.kW)}',
                                              timeLeft: process.estimatedTime,
                                              charged:
                                                  "${process.consumedKwh} ${context.localize(NavigatorLocaleKeys.kW)}",
                                              paid:
                                                  process.money.isEmpty ? '-' : MyFunctions.formatCurrency(process.money),
                                            ),
                                            const SizedBox(height: 12),
                                            if (process.status == ChargingProcessStatus.PARKING.name) ...{
                                              ParkingCard(
                                                parkingPrice:
                                                    MyFunctions.formatNumber(process.payedParkingPrice.toString()),
                                                payedParkingLasts: process.payedParkingLasts,
                                                payedParkingWillStartAfter: process.payedParkingWillStartAfter,
                                                isPayedPeriodStarted: process.isPayedParkingStarted,
                                              ),
                                            }
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  AnimatedCrossFade(
                                    firstChild: WButton(
                                      onTap: () {
                                        showCustomAdaptiveDialog(
                                          context,
                                          title: context.readLocalize(NavigatorLocaleKeys.stop_charging),
                                          description: context
                                              .readLocalize(NavigatorLocaleKeys.with_this_action_you_stop_charging),
                                          confirmText: context.readLocalize(NavigatorLocaleKeys.finish),
                                          onConfirm: () {
                                            context
                                                .read<ChargingProcessBloc>()
                                                .add(StopChargingProcessEvent(transactionId: process.transactionId));
                                          },
                                        );
                                      },
                                      height: 44,
                                      margin: EdgeInsets.fromLTRB(16, 16, 16, context.padding.bottom + 16),
                                      color: AppColors.amaranth.withOpacity(0.1),
                                      rippleColor: AppColors.amaranth.withAlpha(20),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          SvgPicture.asset(PackageIcons.stop, package: AppConstants.packageImage),
                                          const SizedBox(width: 6),
                                          Text(
                                            context.localize(NavigatorLocaleKeys.stop_charging),
                                            style: context.textTheme.headlineLarge?.copyWith(
                                              fontSize: 15,
                                              color: AppColors.amaranth,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    secondChild: InfoContainer(
                                      infoText:
                                          context.localize(NavigatorLocaleKeys.parking_is_over_disconnect_connector),
                                      color: AppColors.brightSun3.withOpacity(0.16),
                                      iconColor: AppColors.brightSun3,
                                      margin: EdgeInsets.fromLTRB(16, 8, 16, context.padding.bottom + 16),
                                      package: AppConstants.packageImage,
                                    ),
                                    crossFadeState: process.status == ChargingProcessStatus.PARKING.name
                                        ? CrossFadeState.showSecond
                                        : CrossFadeState.showFirst,
                                    duration: AppConstants.animationDuration,
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  String getTitleText(ChargingProcessEntity process, BuildContext context) {
    if (process.freeParkingMinutes != -1 && process.freeParkingMinutes != 0) {
      return context.localize(NavigatorLocaleKeys.pause);
    } else if (process.batteryPercent == -1) {
      return context.localize(NavigatorLocaleKeys.charging_is_starting);
    } else if (process.batteryPercent == 100) {
      return context.localize(NavigatorLocaleKeys.charging_is_ended);
    }
    return context.localize(NavigatorLocaleKeys.charging);
  }
}
