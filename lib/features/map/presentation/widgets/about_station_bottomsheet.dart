import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:formz/formz.dart';
import 'package:i_watt_app/core/config/app_constants.dart';
import 'package:i_watt_app/core/config/app_icons.dart';
import 'package:i_watt_app/core/config/storage_keys.dart';
import 'package:i_watt_app/core/services/storage_repository.dart';
import 'package:i_watt_app/core/util/enums/language_enum.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';
import 'package:i_watt_app/core/util/extensions/dio_exeption_type_extension.dart';
import 'package:i_watt_app/features/map/domain/entities/station_category_entity.dart';
import 'package:i_watt_app/features/profile/domain/usecases/change_language_usecase.dart';
import 'package:i_watt_app/features/common/presentation/widgets/common_loader_dialog.dart';
import 'package:i_watt_app/features/common/presentation/widgets/sheet_header_widget.dart';
import 'package:i_watt_app/features/common/presentation/widgets/sheet_wrapper.dart';
import 'package:i_watt_app/features/common/presentation/widgets/w_button.dart';
import 'package:i_watt_app/features/common/presentation/widgets/w_radio_tile.dart';
import 'package:i_watt_app/features/profile/data/repositories_impl/change_language_repository_impl.dart';
import 'package:i_watt_app/features/profile/presentation/blocs/change_language_bloc/change_language_bloc.dart';
import 'package:i_watt_app/features/profile/presentation/blocs/profile_bloc/profile_bloc.dart';
import 'package:i_watt_app/generated/locale_keys.g.dart';
import 'package:i_watt_app/service_locator.dart';

class AboutStationBottomSheet extends StatefulWidget {
  const AboutStationBottomSheet({
    super.key,
  });

  @override
  State<AboutStationBottomSheet> createState() => _AboutStationBottomSheetState();
}

class _AboutStationBottomSheetState extends State<AboutStationBottomSheet> {
  late List<StationCategoryEntity> stationTypes;
  late List<StationCategoryEntity> stationStatuses;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    stationTypes = [
      StationCategoryEntity(
        name: LocaleKeys.station_gasoline.tr(),
        icon: AppIcons.stationGasoline,
      ),
      StationCategoryEntity(
        name: LocaleKeys.station_metan.tr(),
        icon: AppIcons.stationMetan,
      ),
      StationCategoryEntity(
        name: LocaleKeys.station_propan.tr(),
        icon: AppIcons.stationPropan,
      ),
      StationCategoryEntity(
        name: LocaleKeys.station_electric.tr(),
        icon: AppIcons.stationElectric,
      ),
      StationCategoryEntity(
        name: LocaleKeys.station_fast_electric.tr(),
        icon: AppIcons.stationFastElectric,
      ),
    ];

    stationStatuses = [
      StationCategoryEntity(
        name: LocaleKeys.station_cheapest.tr(),
        icon: AppIcons.stationCheapest,
      ),
      StationCategoryEntity(
        name: LocaleKeys.station_has_discount.tr(),
        icon: AppIcons.stationHasDiscount,
      ),
      StationCategoryEntity(
        name: LocaleKeys.station_simple.tr(),
        icon: AppIcons.stationSimple,
      ),
      StationCategoryEntity(
        name: LocaleKeys.station_not_working.tr(),
        icon: AppIcons.stationNotWorking,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion(
      value: SystemUiOverlayStyle.light.copyWith(
        systemNavigationBarColor: context.themedColors.whiteToCyprus,
      ),
      child: Padding(
        padding: EdgeInsets.only(
          top: MediaQueryData.fromView(View.of(context)).padding.top,
        ),
        child: SheetWrapper(
          color: context.colorScheme.surface,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SheetHeaderWidget(
                title: LocaleKeys.information_about_characters.tr(),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  LocaleKeys.stations.tr(),
                  style: context.textTheme.bodyMedium!.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Divider(
                color: context.theme.dividerColor,
                height: 0,
                indent: 16,
                thickness: 1,
              ),
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: stationTypes.length,
                itemBuilder: (context, index) {
                  final stationType = stationTypes[index];
                  return ListTile(
                    leading: Container(
                      width: 50,
                      height: 50,
                      padding: const EdgeInsets.all(4),
                      child: SvgPicture.asset(
                        stationType.icon,
                        width: 50,
                        height: 50,
                      ),
                    ),
                    title: Text(
                      stationType.name,
                      style: context.textTheme.bodyMedium,
                    ),
                  );
                },
                separatorBuilder: (context, index) {
                  return Divider(
                    color: context.theme.dividerColor,
                    height: 0,
                    indent: 78,
                    thickness: 1,
                  );
                },
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  LocaleKeys.stations_statuses.tr(),
                  style: context.textTheme.bodyMedium!.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Divider(
                color: context.theme.dividerColor,
                height: 0,
                indent: 16,
                thickness: 1,
              ),
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: stationStatuses.length,
                itemBuilder: (context, index) {
                  final stationStatus = stationStatuses[index];
                  return ListTile(
                    leading: Container(
                      width: 50,
                      height: 50,
                      padding: const EdgeInsets.all(4),
                      child: SvgPicture.asset(
                        stationStatus.icon,
                        width: 50,
                        height: 50,
                      ),
                    ),
                    title: Text(
                      stationStatus.name,
                      style: context.textTheme.bodyMedium,
                    ),
                  );
                },
                separatorBuilder: (context, index) {
                  return Divider(
                    color: context.theme.dividerColor,
                    height: 0,
                    indent: 78,
                    thickness: 1,
                  );
                },
              ),
              SizedBox(
                height: 100,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
