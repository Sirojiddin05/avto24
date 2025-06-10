import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';

import 'package:avto_24_navigator_package/core/util/enums/gasoline_types_enum.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/core/util/my_functions.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/location_status_badge.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/saved_icon_container.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_custom_tappable_button.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_highlighted_text.dart';
import 'package:avto_24_navigator_package/features/list/domain/entities/location_entity.dart';
import 'package:avto_24_navigator_package/features/list/presentation/widgets/location_card_data_row.dart';
import 'package:avto_24_navigator_package/features/list/presentation/widgets/location_data_divider_circle.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/change_language_bloc/change_language_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

class FuelLocationCard extends StatefulWidget {
  final LocationEntity location;
  final String highlightedTitle;
  final VoidCallback onTap;
  final bool hasSavedIcon;

  const FuelLocationCard({
    super.key,
    this.highlightedTitle = '',
    this.hasSavedIcon = false,
    required this.location,
    required this.onTap,
  });

  @override
  State<FuelLocationCard> createState() => _FuelLocationCardState();
}

class _FuelLocationCardState extends State<FuelLocationCard> with AutomaticKeepAliveClientMixin {
  String getFirstThatNotEmpty(List<List<String>> stations) {
    for (final station in stations) {
      for (final power in station) {
        if (power.isNotEmpty) {
          return power.replaceAll(' ', '');
        }
      }
    }

    return '';
  }

  List<String> getList(List<List<String>> stations) {
    final List<String> list = [];
    for (final station in stations) {
      for (final power in station) {
        list.add(power.replaceAll(' ', ''));
      }
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Container(
      decoration: BoxDecoration(
        color: context.colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            offset: const Offset(0, 4),
            blurRadius: 6,
            spreadRadius: 0,
            color: AppColors.black.withOpacity(.05),
          ),
          BoxShadow(
            offset: const Offset(0, 1),
            blurRadius: 0,
            spreadRadius: 1,
            color: AppColors.black.withOpacity(.05),
          ),
          BoxShadow(
            offset: const Offset(0, 0),
            blurRadius: 0,
            spreadRadius: 1,
            color: AppColors.black.withOpacity(.05),
          ),
        ],
      ),
      child: WCustomTappableButton(
        onTap: widget.onTap,
        rippleColor: context.theme.splashColor,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: EdgeInsets.fromLTRB(16, widget.hasSavedIcon ? 0 : 16, widget.hasSavedIcon ? 0 : 16, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 44,
                    width: 44,
                    margin: EdgeInsets.only(top: widget.hasSavedIcon ? 16 : 0),
                    alignment: Alignment.center,
                    decoration: ShapeDecoration(
                      color: getColor(),
                      shape: const OvalBorder(
                        side: BorderSide(
                          color: AppColors.white, // AppColors.jungleMist
                          width: 4,
                          strokeAlign: BorderSide.strokeAlignInside,
                        ),
                      ),
                    ),
                    child: SvgPicture.asset(
                      getIcon(),
                      package: AppConstants.packageImage,
                      // height: 24,
                      // width: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(top: widget.hasSavedIcon ? 16 : 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          HighlightedText(
                            allText: "${widget.location.name} ${widget.location.legalName}",
                            highlightedText: widget.highlightedTitle,
                            textAlign: TextAlign.left,
                            maxLines: 2,
                          ),
                          const SizedBox(height: 6),
                          LocationStatusBadge(isOpen: widget.location.isOpenNow),
                        ],
                      ),
                    ),
                  ),
                  if (widget.hasSavedIcon) ...{
                    SavedUnSaveButton(
                      location: widget.location.copyWith(isFavorite: true),
                    ),
                  },
                ],
              ),
              const SizedBox(height: 12),
              Container(
                height: 1,
                decoration: BoxDecoration(color: context.theme.dividerColor),
                margin: const EdgeInsets.only(bottom: 8),
              ),
              Row(
                children: [
                  if (fuelTypes.isNotEmpty) ...{
                    LocationCardDataRow(
                      package: AppConstants.packageImage,
                      icon: AppConstants.icons.fuelPump,
                      value: fuelTypes,
                    ),
                  },
                  if (fuelTypes.isNotEmpty && widget.location.spotsCount > 0) ...{
                    const LocationDataDividerCircle(),
                  },
                  if (widget.location.spotsCount > 0) ...{
                    LocationCardDataRow(
                      package: AppConstants.packageImage,
                      icon: AppConstants.icons.fuelStation,
                      value:
                      "${widget.location.spotsCount} ${context.localize(MyFunctions.getSpotsDueToQuantity(widget
                          .location.spotsCount))}",
                    ),
                  },
                  if ((widget.location.spotsCount > 0 || fuelTypes.isNotEmpty) && widget.location.distance != -1) ...{
                    const LocationDataDividerCircle(),
                  },
                  if (widget.location.distance != -1) ...{
                    LocationCardDataRow(
                      package: AppConstants.packageImage,
                      icon: context.themedIcons.runner,
                      // value: MyFunctions.getDistanceValue(widget.location.distance),
                      value: context.watch<LanguageBloc>().getHasDynamicValueText(
                        MyFunctions.getDistanceValue(),
                        ["${widget.location.distance}"],
                      ),
                    ),
                  }
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  String get fuelTypes {
    widget.location.fuels.retainWhere((e) => e.contains('PETROL'));
    final powerTypes = widget.location.fuels.map((e) {
      if (e.contains('PETROL')) {
        return PetrolTypes.getTitleFromKey(e);
      }
    }).toList();

    return powerTypes.join(', ');
  }

  String getIcon() {
    if (widget.location.fuels.isEmpty) {
      return AppConstants.icons.locationPetrol;
    }
    final first = widget.location.fuels.first;
    if (first.contains('PETROL')) {
      return AppConstants.icons.locationPetrol;
    }
    if (first.contains('METHANE') || first.contains('PROPANE')) {
      return AppConstants.icons.locationGas;
    }
    if (first.contains('DIESEL')) {
      return AppConstants.icons.locationDiesel;
    }
    return AppConstants.icons.locationPetrol;
  }

  Color getColor() {
    if (!widget.location.isOpenNow) {
      return AppColors.jungleMist;
    }
    if (widget.location.fuels.isEmpty) {
      return AppColors.dodgerBlue;
    }
    final first = widget.location.fuels.first;
    if (first.contains('PETROL')) {
      return AppColors.dodgerBlue;
    }
    if (first.contains('METHANE')) {
      return AppColors.limeGreen;
    }
    if (first.contains('PROPANE')) {
      return AppColors.internationOrange;
    }
    return AppColors.solitude1;
  }

  @override
  bool get wantKeepAlive => true;
}
