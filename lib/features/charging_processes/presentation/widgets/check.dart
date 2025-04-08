import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/core/util/my_functions.dart';
import 'package:avto_24_navigator_package/features/charging_processes/presentation/widgets/check_data_column.dart';
import 'package:avto_24_navigator_package/features/charging_processes/presentation/widgets/cheque_widget_wrapper.dart';
import 'package:avto_24_navigator_package/features/common/domain/entities/transaction_message.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';
import 'package:path/path.dart';

class ChequeWidget extends StatelessWidget {
  final TransactionMessageEntity cheque;

  const ChequeWidget({super.key, required this.cheque});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ChequeWidgetWrapper(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CheckDataColumn(
                title: "${context.localize(NavigatorLocaleKeys.charging_id)}:",
                data: cheque.transactionId.toString(),
                padding: const EdgeInsets.only(bottom: 10),
              ),
              Divider(color: context.theme.dividerColor, height: 1, thickness: 1),
              CheckDataColumn(
                title: "${context.localize(NavigatorLocaleKeys.charging_start_time)}:",
                data: MyFunctions.getEventTime(cheque.chargingHasStartedAt),
              ),
              Divider(color: context.theme.dividerColor, height: 1, thickness: 1),
              CheckDataColumn(
                title: "${context.localize(NavigatorLocaleKeys.charging_end_time)}:",
                data: MyFunctions.getEventTime(cheque.chargingHasEndedAt),
              ),
              Divider(color: context.theme.dividerColor, height: 1, thickness: 1),
              CheckDataColumn(
                title: "${context.localize(NavigatorLocaleKeys.station_cpital)}:",
                data: '${cheque.vendorName} "${cheque.locationName}"',
              ),
              Divider(color: context.theme.dividerColor, height: 1, thickness: 1),
              CheckDataColumn(
                title: "${context.localize(NavigatorLocaleKeys.consumed)}:",
                data: "${cheque.consumedKwh} ${context.localize(NavigatorLocaleKeys.kW)}",
              ),
              Divider(color: context.theme.dividerColor, height: 1, thickness: 1),
              CheckDataColumn(
                title: "${context.localize(NavigatorLocaleKeys.free_parking_time)}:",
                data: hasPaidParking ? freeParkingTime(context) : parkingTime(context),
                padding: const EdgeInsets.only(top: 10),
              ),
              if (hasPaidParking) ...{
                Divider(color: context.theme.dividerColor, height: 1, thickness: 1),
                CheckDataColumn(
                  title: "${context.localize(NavigatorLocaleKeys.paid_parking)}:",
                  data: parkingTime(context),
                  padding: const EdgeInsets.only(top: 10),
                ),
              },
            ],
          ),
        ),
        const SizedBox(height: 12),
        ChequeWidgetWrapper(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CheckDataColumn(
                title: "${context.localize(NavigatorLocaleKeys.parking_price)}:",
                data: MyFunctions.formatCurrency(cheque.parkingPrice),
                padding: const EdgeInsets.only(bottom: 10),
              ),
              Divider(color: context.theme.dividerColor, height: 1, thickness: 1),
              CheckDataColumn(
                title: "${context.localize(NavigatorLocaleKeys.total_charging_price)}:",
                data: MyFunctions.formatCurrency(cheque.chargingPrice),
                padding: const EdgeInsets.only(top: 10),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        ChequeWidgetWrapper(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  '${context.localize(NavigatorLocaleKeys.payed)}:',
                  style: context.textTheme.headlineSmall,
                ),
              ),
              Text(
                MyFunctions.formatCurrency(cheque.totalPrice),
                style: context.textTheme.displayMedium,
              ),
            ],
          ),
        ),
      ],
    );
  }

  bool get hasPaidParking {
    final difference = MyFunctions.getDifferenceBetweenDatesInDuration(cheque.parkingStartTime, cheque.parkingEndTime);
    final parkingTime = difference.inSeconds;
    final freeParkingTime = Duration(minutes: cheque.freeParkingMinutes).inSeconds;
    return parkingTime > freeParkingTime;
  }

  String parkingTime(BuildContext context) {
    if (cheque.parkingStartTime.isEmpty || cheque.parkingEndTime.isEmpty) {
      return '-';
    }
    if (!hasPaidParking) {
      final difference = MyFunctions.getDifferenceBetweenDatesInDuration(cheque.parkingStartTime, cheque.parkingEndTime);
      final time = MyFunctions.getDifferenceBetweenDatesInString(difference, context);
      return time;
    } else {
      final difference = MyFunctions.getDifferenceBetweenDatesInDuration(cheque.parkingStartTime, cheque.parkingEndTime);
      final freeParkingTime = Duration(minutes: cheque.freeParkingMinutes).inSeconds;
      final paidParkingTime = Duration(seconds: difference.inSeconds - freeParkingTime);
      final time = MyFunctions.getDifferenceBetweenDatesInString(paidParkingTime, context);
      return time;
    }
  }

  String freeParkingTime(BuildContext context) {
    final freeParkingTime = Duration(minutes: cheque.freeParkingMinutes);

    final time = MyFunctions.getDifferenceBetweenDatesInString(freeParkingTime, context);
    return time;
  }
}
