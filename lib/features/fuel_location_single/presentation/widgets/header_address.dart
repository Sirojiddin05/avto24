import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/config/app_icons.dart';
import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/config/storage_keys.dart';
import 'package:avto_24_navigator_package/core/services/storage_repository.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/shimmer_loader.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_scale_animation.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/map_station_detail_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/work_times_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/work_time_dialog.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/change_language_bloc/change_language_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

class FuelLocationSingleHeaderAddress extends SliverPersistentHeaderDelegate {
  final String locationAddress;
  final String distance;
  final FuelLocationSingleEntity fuelDetail;
  final bool isLoading;

  const FuelLocationSingleHeaderAddress({
    required this.locationAddress,
    this.distance = '',
    required this.fuelDetail,
    this.isLoading = false,
  });

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Shimmer(
      child: Container(
        height: 76,
        padding: const EdgeInsets.symmetric(vertical: 6),
        decoration: BoxDecoration(
          color: context.colorScheme.primaryContainer,
          border: const Border(
            bottom: BorderSide(
              color: AppColors.solitude,
              width: 1,
            ),
          ),
        ),
        child: ShimmerLoading(
          isLoading: isLoading,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 16, right: 16),
                child: isLoading
                    ? ShimmerContainer(height: 14, width: context.sizeOf.width * .4, borderRadius: 4)
                    : Text(
                        locationAddress.isEmpty ? fuelDetail.address : locationAddress,
                        maxLines: 1,
                        style: context.textTheme.titleMedium!.copyWith(fontSize: 12),
                        overflow: TextOverflow.ellipsis,
                      ),
              ),
              WScaleAnimation(
                isDisabled: !(fuelDetail.workType != 1 && fuelDetail.workTimes.isNotEmpty),
                onTap: () {
                  if (fuelDetail.workType != 1 && fuelDetail.workTimes.isNotEmpty) {
                    showModalBottomSheet(
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(24),
                          topLeft: Radius.circular(24),
                        ),
                      ),
                      context: context,
                      builder: (_) {
                        return BlocProvider.value(
                          value: context.read<LanguageBloc>(),
                          child: WorkTimeDialog(workingDays: fuelDetail.workTimes),
                        );
                      },
                    );
                  }
                },
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      isLoading
                          ? const ShimmerContainer(height: 18, width: 18 * 2.3, borderRadius: 4)
                          : Container(
                              padding: const EdgeInsets.only(
                                left: 4,
                                right: 4,
                                bottom: 2,
                                top: 2,
                              ),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(4),
                                  color: fuelDetail.isOpenNow ? AppColors.moderationApproved : AppColors.errorText),
                              child: Text(
                                fuelDetail.isOpenNow
                                    ? context.localize(NavigatorLocaleKeys.open)
                                    : context.localize(NavigatorLocaleKeys.closed),
                                style: context.textTheme.bodySmall!.copyWith(
                                  color: AppColors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: 'Roboto',
                                ),
                              ),
                            ),
                      const SizedBox(width: 4),
                      workingNow(
                        context,
                        workDays: fuelDetail.workTimes,
                        workType: fuelDetail.workType,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Text workingNow(
    BuildContext context, {
    required List<WorkTimesEntity> workDays,
    required int workType,
  }) {
    bool languageRuOrEn = StorageRepository.getString(StorageKeys.currentLanguage) == 'ru' ||
        StorageRepository.getString(StorageKeys.currentLanguage) == 'en';

    /// If company work_type is equal to 1, this company works 24/7
    if (workType == 1) {
      if (languageRuOrEn) {
        return Text.rich(
          TextSpan(
              text: context.localize(NavigatorLocaleKeys.works),
              style: context.textTheme.bodySmall!
                  .copyWith(color: AppColors.tangaroa, fontSize: 12, fontWeight: FontWeight.w400, fontFamily: 'Roboto'),
              children: [
                const WidgetSpan(child: SizedBox(width: 4)),
                TextSpan(
                  text: "24/7",
                  style: context.textTheme.labelLarge!
                      .copyWith(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.dodgerBlue, fontFamily: 'Roboto'),
                ),
              ]),
        );
      } else {
        return Text.rich(
          TextSpan(
            text: "24/7",
            style: context.textTheme.labelLarge!
                .copyWith(fontSize: 14, fontWeight: FontWeight.w500, fontFamily: 'Roboto', color: AppColors.dodgerBlue),
            children: [
              const WidgetSpan(child: SizedBox(width: 4)),
              TextSpan(
                text: context.localize(NavigatorLocaleKeys.works),
                style: context.textTheme.bodySmall!
                    .copyWith(color: AppColors.tangaroa, fontSize: 12, fontWeight: FontWeight.w400, fontFamily: 'Roboto'),
              ),
            ],
          ),
        );
      }
    }

    /// In other cases, we will check working time
    bool isWorkingNow = false;
    bool isWorkingDayToday = false;
    var now = DateTime.now();
    List<String> weekDays = [
      context.localize(NavigatorLocaleKeys.monday),
      context.localize(NavigatorLocaleKeys.tuesday),
      context.localize(NavigatorLocaleKeys.wednesday),
      context.localize(NavigatorLocaleKeys.thursday),
      context.localize(NavigatorLocaleKeys.friday),
      context.localize(NavigatorLocaleKeys.saturday),
      context.localize(NavigatorLocaleKeys.sunday),
    ];

    WorkTimesEntity today = const WorkTimesEntity();
    for (var item in workDays) {
      if (item.day == now.weekday - 1) {
        today = item;
        final startTime = DateTime(
            now.year, now.month, now.day, int.parse(today.start.substring(0, 2)), int.parse(today.start.substring(3, 5)));
        final endTime =
            DateTime(now.year, now.month, now.day, int.parse(today.end.substring(0, 2)), int.parse(today.end.substring(3, 5)));
        isWorkingNow = now.isAfter(startTime) && now.isBefore(endTime);
        isWorkingDayToday = now.isBefore(startTime);
        break;
      }
    }

    if (isWorkingNow) {
      String endTime = today.end.substring(0, 5);
      if (languageRuOrEn) {
        return Text.rich(
          TextSpan(
              text: context.localize(NavigatorLocaleKeys.open_until),
              style: context.textTheme.bodySmall!
                  .copyWith(color: AppColors.tangaroa, fontSize: 12, fontWeight: FontWeight.w400, fontFamily: 'Roboto'),
              children: [
                const WidgetSpan(child: SizedBox(width: 4)),
                TextSpan(
                  text: endTime,
                  style: context.textTheme.labelLarge!
                      .copyWith(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.dodgerBlue, fontFamily: 'Roboto'),
                ),
                WidgetSpan(
                    child: Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: SvgPicture.asset(AppIcons.arrowDown),
                )),
              ]),
        );
      } else {
        return Text.rich(
          TextSpan(
              text: endTime,
              style: context.textTheme.labelLarge!
                  .copyWith(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.dodgerBlue, fontFamily: 'Roboto'),
              children: [
                const WidgetSpan(child: SizedBox(width: 8)),
                TextSpan(
                  text: context.localize(NavigatorLocaleKeys.open_until),
                  style: context.textTheme.bodySmall!
                      .copyWith(color: AppColors.tangaroa, fontSize: 12, fontWeight: FontWeight.w400, fontFamily: 'Roboto'),
                ),
                const WidgetSpan(child: SizedBox(width: 4)),
                WidgetSpan(
                    child: Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: SvgPicture.asset(AppIcons.arrowDown),
                )),
              ]),
        );
      }
    } else {
      String openWeekDay = '';
      String openTime = '00:00';
      if (isWorkingDayToday) {
        openWeekDay = weekDays[today.day];
        openTime = today.start.substring(0, 5);
      } else {
        bool hasNextWorkDay = false;
        WorkTimesEntity nextWorkDay = const WorkTimesEntity();
        if (workDays.isNotEmpty) {
          for (var workDay in workDays) {
            if (!hasNextWorkDay) {
              nextWorkDay = workDay;
            }
            if (workDay.day > now.weekday - 1) {
              hasNextWorkDay = true;
            }
          }
          if (hasNextWorkDay) {
            openWeekDay = weekDays[nextWorkDay.day];
            openTime = nextWorkDay.start.substring(0, 5);
          } else {
            openWeekDay = weekDays[workDays.first.day];
            openTime = workDays.first.start.substring(0, 5);
          }
        }
      }
      if (languageRuOrEn && workDays.isNotEmpty) {
        return Text.rich(
          TextSpan(
              text: "${context.localize(NavigatorLocaleKeys.close_until)} $openWeekDay",
              style: context.textTheme.bodySmall!
                  .copyWith(color: AppColors.tangaroa, fontSize: 12, fontWeight: FontWeight.w400, fontFamily: 'Roboto'),
              children: [
                const WidgetSpan(child: SizedBox(width: 4)),
                TextSpan(
                  text: openTime,
                  style: context.textTheme.labelLarge!
                      .copyWith(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.dodgerBlue1, fontFamily: 'Roboto'),
                ),
                WidgetSpan(child: SvgPicture.asset(AppIcons.arrowDown)),
              ]),
        );
      } else if (workDays.isNotEmpty) {
        return Text.rich(
          TextSpan(
            text: openWeekDay,
            style: context.textTheme.bodySmall!
                .copyWith(color: AppColors.tangaroa, fontSize: 12, fontWeight: FontWeight.w400, fontFamily: 'Roboto'),
            children: [
              const WidgetSpan(child: SizedBox(width: 4)),
              TextSpan(
                text: openTime,
                style: context.textTheme.labelLarge!
                    .copyWith(fontSize: 14, fontWeight: FontWeight.w500, fontFamily: 'Roboto', color: AppColors.dodgerBlue1),
              ),
              TextSpan(
                text: " ${context.localize(NavigatorLocaleKeys.close_until)}",
                style: context.textTheme.bodySmall!
                    .copyWith(color: AppColors.tangaroa, fontSize: 12, fontWeight: FontWeight.w400, fontFamily: 'Roboto'),
              ),
              WidgetSpan(
                child: Padding(
                  padding: const EdgeInsets.only(left: 4.0),
                  child: SvgPicture.asset(AppIcons.arrowDown),
                ),
              ),
            ],
          ),
        );
      } else {
        return Text(
          context.localize(NavigatorLocaleKeys.no_schedule_time),
          style: context.textTheme.bodySmall!
              .copyWith(color: AppColors.secondaryText, fontSize: 12, fontWeight: FontWeight.w400, fontFamily: 'Roboto'),
        );
      }
    }
  }

  @override
  double get maxExtent => 71;

  @override
  double get minExtent => 71;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) => this != oldDelegate;
}
