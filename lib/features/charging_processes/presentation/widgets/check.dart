import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/core/util/my_functions.dart';
import 'package:avto_24_navigator_package/features/charging_processes/presentation/widgets/check_data_column.dart';
import 'package:avto_24_navigator_package/features/charging_processes/presentation/widgets/cheque_widget_wrapper.dart';
import 'package:avto_24_navigator_package/features/common/domain/entities/transaction_message.dart';
import 'package:avto_24_navigator_package/generated/locale_keys.g.dart';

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
                title: "${LocaleKeys.charging_id.tr()}:",
                data: cheque.transactionId.toString(),
                padding: const EdgeInsets.only(bottom: 10),
              ),
              Divider(color: context.theme.dividerColor, height: 1, thickness: 1),
              CheckDataColumn(
                title: "${LocaleKeys.charging_start_time.tr()}:",
                data: MyFunctions.getEventTime(cheque.chargingHasStartedAt),
              ),
              Divider(color: context.theme.dividerColor, height: 1, thickness: 1),
              CheckDataColumn(
                title: "${LocaleKeys.charging_end_time.tr()}:",
                data: MyFunctions.getEventTime(cheque.chargingHasEndedAt),
              ),
              Divider(color: context.theme.dividerColor, height: 1, thickness: 1),
              CheckDataColumn(
                title: "${LocaleKeys.station_cpital.tr()}:",
                data: '${cheque.vendorName} "${cheque.locationName}"',
              ),
              Divider(color: context.theme.dividerColor, height: 1, thickness: 1),
              CheckDataColumn(
                title: "${LocaleKeys.consumed.tr()}:",
                data: "${cheque.consumedKwh} ${LocaleKeys.kW.tr()}",
              ),
              Divider(color: context.theme.dividerColor, height: 1, thickness: 1),
              CheckDataColumn(
                title: "${LocaleKeys.free_parking_time.tr()}:",
                data: hasPaidParking ? freeParkingTime : parkingTime,
                padding: const EdgeInsets.only(top: 10),
              ),
              if (hasPaidParking) ...{
                Divider(color: context.theme.dividerColor, height: 1, thickness: 1),
                CheckDataColumn(
                  title: "${LocaleKeys.paid_parking.tr()}:",
                  data: parkingTime,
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
                title: "${LocaleKeys.parking_price.tr()}:",
                data: MyFunctions.formatCurrency(cheque.parkingPrice),
                padding: const EdgeInsets.only(bottom: 10),
              ),
              Divider(color: context.theme.dividerColor, height: 1, thickness: 1),
              CheckDataColumn(
                title: "${LocaleKeys.total_charging_price.tr()}:",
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
                  '${LocaleKeys.payed.tr()}:',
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

  String get parkingTime {
    if (cheque.parkingStartTime.isEmpty || cheque.parkingEndTime.isEmpty) {
      return '-';
    }
    if (!hasPaidParking) {
      final difference =
          MyFunctions.getDifferenceBetweenDatesInDuration(cheque.parkingStartTime, cheque.parkingEndTime);
      final time = MyFunctions.getDifferenceBetweenDatesInString(difference);
      return time;
    } else {
      final difference =
          MyFunctions.getDifferenceBetweenDatesInDuration(cheque.parkingStartTime, cheque.parkingEndTime);
      final freeParkingTime = Duration(minutes: cheque.freeParkingMinutes).inSeconds;
      final paidParkingTime = Duration(seconds: difference.inSeconds - freeParkingTime);
      final time = MyFunctions.getDifferenceBetweenDatesInString(paidParkingTime);
      return time;
    }
  }

  String get freeParkingTime {
    final freeParkingTime = Duration(minutes: cheque.freeParkingMinutes);

    final time = MyFunctions.getDifferenceBetweenDatesInString(freeParkingTime);
    return time;
  }
}
