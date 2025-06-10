import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';

import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/enums/connector_status.dart';
import 'package:avto_24_navigator_package/core/util/enums/pop_up_status.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/authorization/presentation/blocs/authentication_bloc/authentication_bloc.dart';
import 'package:avto_24_navigator_package/features/charge_location_single/domain/entities/connector_entity.dart';
import 'package:avto_24_navigator_package/features/charging_processes/presentation/bloc/charging_process_bloc/charging_process_bloc.dart';
import 'package:avto_24_navigator_package/features/charging_processes/presentation/pages/charging_process_sheet.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/adaptive_dialog.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_button.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/change_language_bloc/change_language_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:formz/formz.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

class ConnectorCard extends StatelessWidget {
  final ConnectorEntity connector;
  final String price;
  final bool isNearToStation;
  final String locationName;

  const ConnectorCard({
    super.key,
    required this.connector,
    required this.price,
    required this.isNearToStation,
    required this.locationName,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      height: 104,
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: context.colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            offset: const Offset(0, 4),
            blurRadius: 6,
            color: AppColors.black.withOpacity(.05),
          ),
          BoxShadow(
            offset: const Offset(0, 1),
            spreadRadius: .5,
            color: AppColors.black.withOpacity(.05),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: AppColors.stationActiveGradient.map((e) => e.withAlpha(200)).toList(),
                  ),
                ),
                child: Container(
                  width: 30,
                  height: 30,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6.5),
                    gradient: const LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: AppColors.stationActiveGradient,
                    ),
                    boxShadow: [
                      BoxShadow(
                        offset: const Offset(0, 6),
                        color: AppColors.dodgerBlue.withOpacity(.3),
                        blurRadius: 30,
                      ),
                    ],
                  ),
                  child: Text(
                    connector.name,
                    style: context.textTheme.displaySmall!.copyWith(color: AppColors.white),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  children: [
                    Text(
                      "${connector.standard.maxVoltage} kW",
                      textAlign: TextAlign.center,
                      style: context.textTheme.labelLarge!.copyWith(color: AppColors.blueBayoux),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '$price UZS',
                      textAlign: TextAlign.center,
                      style: context.textTheme.bodyLarge,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              SvgPicture.network(
                connector.standard.icon,
                width: 32,
                height: 32,
              )
            ],
          ),
          const Spacer(),
          IgnorePointer(
            ignoring: !(connector.status == 'Preparing' && isNearToStation),
            child: BlocBuilder<AuthenticationBloc, AuthenticationState>(
              builder: (context, authState) {
                return BlocConsumer<ChargingProcessBloc, ChargingProcessState>(
                  listenWhen: (o, n) {
                    final isThisConnector = connector.id == n.processes.last.connector.id;
                    final isStartStatusChanged = o.startProcessStatus != n.startProcessStatus;
                    return isThisConnector && isStartStatusChanged;
                  },
                  listener: (BuildContext context, ChargingProcessState state) async {
                    if (state.startProcessStatus.isFailure) {
                      context.showPopUp(context, PopUpStatus.failure,
                          // bloc send 2 key in 1 value
                          message: context.read<LanguageBloc>().getSplitErrorMessage(state.startProcessErrorMessage));
                    } else if (state.startProcessStatus.isSuccess) {
                      Navigator.popUntil(context, (route) => route.isFirst);
                      showCupertinoModalBottomSheet(
                        context: context,
                        backgroundColor: AppColors.white,
                        enableDrag: false,
                        isDismissible: false,
                        builder: (ctx) {
                          return ChargingProcessSheet(connector: connector);
                        },
                      );
                    }
                  },
                  buildWhen: (o, n) {
                    return o.startProcessStatus != n.startProcessStatus;
                  },
                  builder: (context, state) {
                    return WButton(
                      height: 32,
                      borderRadius: 10,
                      color: getColor().withOpacity(0.1),
                      rippleColor: AppColors.dodgerBlue.withAlpha(30),
                      isLoading: connector.status == 'Preparing' &&
                          isNearToStation &&
                          state.startProcessStatus.isInProgress &&
                          connector.id == state.processes.last.connector.id,
                      loadingWidget: CupertinoActivityIndicator(
                        color: context.theme.primaryColor,
                        radius: 9,
                      ),
                      onTap: () {
                        if (authState.authenticationStatus.isAuthenticated) {
                          if (connector.status == 'Preparing' && isNearToStation) {
                            context.read<ChargingProcessBloc>().add(
                                  CreateChargingProcessEvent(
                                    connector,
                                    locationName: locationName,
                                  ),
                                );
                          }
                        } else {
                          showLoginSheet(context, onConfirm: () {
                            context.read<AuthenticationBloc>().add(CallLoginEvent());
                            // Navigator.of(context).push(
                            //   MaterialPageRoute(
                            //     builder: (context) => const SignInPage(),
                            //   ),
                            // );
                          });
                        }
                      },
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          getIcon(),
                          const SizedBox(width: 4),
                          Text(
                            getText(context),
                            style: context.textTheme.labelLarge!.copyWith(
                              color: getColor(),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Color getColor() {
    final status = ConnectorStatus.fromString(connector.status);
    if (connector.status == 'Preparing' && isNearToStation) {
      return AppColors.dodgerBlue;
    } else if (connector.status == 'Available' && isNearToStation) {
      return AppColors.amaranth;
    } else if (status.isNotWorking) {
      return AppColors.blueBayoux;
    } else {
      return status.color;
    }
  }

  Widget getIcon() {
    final status = ConnectorStatus.fromString(connector.status);
    if (status.isBusy || status.isBooked) return const SizedBox.shrink();
    if (connector.status == 'Preparing' && isNearToStation) {
      return SvgPicture.asset(package: AppConstants.packageImage, AppConstants.icons.preparing);
    } else if (connector.status == 'Available' && isNearToStation) {
      return SvgPicture.asset(package: AppConstants.packageImage, AppConstants.icons.connect);
    } else if (status.isNotWorking) {
      return SvgPicture.asset(package: AppConstants.packageImage, AppConstants.icons.notworkingStatus);
    } else {
      return SvgPicture.asset(status.icon());
    }
  }

  String getText(BuildContext context) {
    final status = ConnectorStatus.fromString(connector.status);
    if (connector.status == 'Preparing' && isNearToStation) {
      return context.localize(NavigatorLocaleKeys.start_charging);
    } else if (connector.status == 'Available' && isNearToStation) {
      return context.localize(NavigatorLocaleKeys.connect_car);
    } else {
      return status.title.tr();
    }
  }
}
