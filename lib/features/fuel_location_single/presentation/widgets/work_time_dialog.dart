import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_watt_app/core/config/app_colors.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';
import 'package:i_watt_app/core/util/my_functions.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/entities/work_times_entity.dart';
import 'package:i_watt_app/generated/locale_keys.g.dart';

class WorkTimeDialog extends StatefulWidget {
  WorkTimeDialog({Key? key, required this.workingDays}) : super(key: key);
  List<WorkTimesEntity> workingDays;

  @override
  State<WorkTimeDialog> createState() => _WorkTimeDialogState();
}

class _WorkTimeDialogState extends State<WorkTimeDialog> {
  Map<String, WorkTimesEntity> allDays = {};
  var today = DateTime.now();
  late List<String> weekDays;

  @override
  void initState() {
    super.initState();
    weekDays = [
      LocaleKeys.monday.tr(),
      LocaleKeys.tuesday.tr(),
      LocaleKeys.wednesday.tr(),
      LocaleKeys.thursday.tr(),
      LocaleKeys.friday.tr(),
      LocaleKeys.saturday.tr(),
      LocaleKeys.sunday.tr(),

      // context.read<LocaleBloc>().state.localeEntity.monday,
      // context.read<LocaleBloc>().state.localeEntity.tuesday,
      // context.read<LocaleBloc>().state.localeEntity.wednesday,
      // context.read<LocaleBloc>().state.localeEntity.thursday,
      // context.read<LocaleBloc>().state.localeEntity.friday,
      // context.read<LocaleBloc>().state.localeEntity.saturday,
      // context.read<LocaleBloc>().state.localeEntity.sunday,
    ];

    for (var i = 0; i < 7; i++) {
      allDays.addAll({
        weekDays[i]: widget.workingDays.firstWhere(
          (e) => e.day == i,
          orElse: () => const WorkTimesEntity(),
        ),
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.bottomsheetIndicator,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Flexible(
            child: Container(
              width: double.maxFinite,
              padding: EdgeInsets.only(bottom: context.padding.bottom + 16),
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    height: 55,
                    width: double.maxFinite,
                    padding: const EdgeInsets.fromLTRB(16, 18, 16, 0),
                    decoration: const BoxDecoration(
                      border:
                          Border(bottom: BorderSide(color: AppColors.lavender)),
                    ),
                    child: Text(LocaleKeys.schedule.tr(),
                        // context.watch<LocaleBloc>().state.localeEntity.schedule,
                        style: context.textTheme.titleLarge!.copyWith(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: AppColors.tangaroa,
                            fontFamily: 'Roboto')),
                  ),
                  ...List.generate(7, (index) {
                    bool isTodayDayOff =
                        allDays.values.elementAt(index).day == -1;
                    if (today.weekday == index + 1) {
                      return GestureDetector(
                        onTap: () {
                          print(
                              "${allDays.values.elementAt(index).start}${allDays.values.elementAt(index).end}");
                        },
                        child: ColoredBox(
                          color: AppColors.selectedTabBadge,
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(0, 8, 16, 8),
                            child: Row(
                              children: [
                                Container(
                                  width: 4,
                                  height: 32,
                                  margin: const EdgeInsets.only(right: 12),
                                  decoration: const BoxDecoration(
                                    borderRadius: BorderRadius.horizontal(
                                        right: Radius.circular(4)),
                                    color: AppColors.dodgerBlue1,
                                  ),
                                ),
                                // Expanded(
                                //   child:
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(LocaleKeys.today.tr(),
                                        // context
                                        //     .watch<LocaleBloc>()
                                        //     .state
                                        //     .localeEntity
                                        //     .today,
                                        style: context.textTheme.labelSmall!
                                            .copyWith(
                                                color: AppColors.flagBg,
                                                fontSize: 11,
                                                fontWeight: FontWeight.w500,
                                                fontFamily: 'Roboto')),
                                    Text(allDays.keys.elementAt(index),
                                        style: context.textTheme.titleMedium!
                                            .copyWith(
                                                color: AppColors.dodgerBlue1,
                                                fontSize: 16,
                                                fontWeight: FontWeight.w500,
                                                fontFamily: 'Roboto')),
                                  ],
                                ),
                                // ),
                                const Spacer(),
                                if (isTodayDayOff) ...{
                                  Text(LocaleKeys.closed,
                                      // context
                                      //     .watch<LocaleBloc>()
                                      //     .state
                                      //     .localeEntity
                                      //     .close,
                                      style:
                                          context.textTheme.bodySmall!.copyWith(
                                        color: AppColors.errorText,
                                        fontSize: 12,
                                        fontFamily: 'Roboto',
                                        fontWeight: FontWeight.w400,
                                      )),
                                  const SizedBox(width: 8),
                                  Text(LocaleKeys.day_off.tr(),
                                      // context
                                      //     .watch<LocaleBloc>()
                                      //     .state
                                      //     .localeEntity
                                      //     .dayOff,
                                      style: context.textTheme.bodyMedium!
                                          .copyWith(
                                              color: AppColors.prussianBlue,
                                              fontSize: 14,
                                              fontWeight: FontWeight.w400,
                                              fontFamily: 'Roboto')),
                                } else ...{
                                  isCompanyWorkingNow(
                                    context,
                                    start:
                                        allDays.values.elementAt(index).start,
                                    end: allDays.values.elementAt(index).end,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    getWorkTime(
                                        allDays.values.elementAt(index).start,
                                        allDays.values.elementAt(index).end),
                                    style: context.textTheme.bodyMedium!
                                        .copyWith(
                                            color: AppColors.shuttleGrey,
                                            fontSize: 14,
                                            fontWeight: FontWeight.w400,
                                            fontFamily: 'Roboto'),
                                  )
                                }

                                // else
                              ],
                            ),
                          ),
                        ),
                      );
                    } else {
                      return Padding(
                        padding: const EdgeInsets.fromLTRB(16, 14, 16, 13),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(allDays.keys.elementAt(index),
                                style: context.textTheme.titleMedium!.copyWith(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: 'Roboto',
                                    color: AppColors.tangaroa)),
                            if (isTodayDayOff)
                              Text(LocaleKeys.day_off.tr(),
                                  // context
                                  //     .read<LocaleBloc>()
                                  //     .state
                                  //     .localeEntity
                                  //     .dayOff,
                                  style: context.textTheme.bodyMedium!.copyWith(
                                      color: AppColors.shuttleGrey,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                      fontFamily: 'Roboto'))
                            else
                              Text(
                                getWorkTime(
                                    allDays.values.elementAt(index).start,
                                    allDays.values.elementAt(index).end),
                                style: context.textTheme.bodyMedium!.copyWith(
                                    color: AppColors.shuttleGrey,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    fontFamily: 'Roboto'),
                              ),
                          ],
                        ),
                      );
                    }
                  }),
                  //const Divider(height: 1, color: AppColors.dividerColor),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String getWorkTime(String start, String end) {
    return "${start.substring(0, 5)} - ${end.substring(0, 5)}";
  }

  Widget isCompanyWorkingNow(BuildContext context,
      {required String start, required String end}) {
    var now = DateTime.now();
    final startTime = DateTime(now.year, now.month, now.day,
        int.parse(start.substring(0, 2)), int.parse(start.substring(3, 5)));
    final endTime = DateTime(now.year, now.month, now.day,
        int.parse(end.substring(0, 2)), int.parse(end.substring(3, 5)));

    if (now.isAfter(startTime) && now.isBefore(endTime)) {
      return Container(
        padding: const EdgeInsets.only(left: 4, right: 4, bottom: 2, top: 2),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            color: AppColors.moderationApproved),
        child: Text(LocaleKeys.open,
            // context.watch<LocaleBloc>().state.localeEntity.open,
            style: context.textTheme.bodySmall!.copyWith(
                color: AppColors.white,
                fontSize: 12,
                fontWeight: FontWeight.w400,
                fontFamily: 'Roboto')),
      );
    }
    return Container(
      padding: const EdgeInsets.only(left: 4, right: 4, bottom: 2, top: 2),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4), color: AppColors.errorText),
      child: Text(LocaleKeys.closed,
          // context.watch<LocaleBloc>().state.localeEntity.close,
          style: context.textTheme.bodySmall!.copyWith(
              color: AppColors.white,
              fontSize: 12,
              fontWeight: FontWeight.w400,
              fontFamily: 'Roboto')),
    );
  }
}
