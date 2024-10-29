import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:formz/formz.dart';
import 'package:i_watt_app/core/config/app_colors.dart';
import 'package:i_watt_app/core/config/app_constants.dart';
import 'package:i_watt_app/core/config/app_icons.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';
import 'package:i_watt_app/features/common/presentation/blocs/facilities_bloc/facilities_bloc.dart';
import 'package:i_watt_app/features/common/presentation/widgets/sheet_header_widget.dart';
import 'package:i_watt_app/features/common/presentation/widgets/sheet_wrapper.dart';
import 'package:i_watt_app/features/common/presentation/widgets/w_button.dart';
import 'package:i_watt_app/features/common/presentation/widgets/w_image.dart';
import 'package:i_watt_app/features/common/presentation/widgets/w_switch_tile.dart';
import 'package:i_watt_app/generated/locale_keys.g.dart';

class FacilityTypesSheet extends StatefulWidget {
  final List<int> selectedFacilityTypes;
  final ValueChanged<List<int>> onFacilityTypesChanged;

  const FacilityTypesSheet(
      {super.key,
      required this.selectedFacilityTypes,
      required this.onFacilityTypesChanged});

  @override
  State<FacilityTypesSheet> createState() => _FacilityTypesSheetState();
}

class _FacilityTypesSheetState extends State<FacilityTypesSheet> {
  late List<int> selectedFacilityTypes;

  @override
  void initState() {
    super.initState();
    selectedFacilityTypes = [...widget.selectedFacilityTypes];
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
            children: [
              SheetHeaderWidget(
                title: LocaleKeys.facilities.tr(),
              ),
              const SizedBox(height: 4),
              BlocBuilder<FacilitiesBloc, FacilitiesState>(
                buildWhen: (previous, current) =>
                    previous.facilities != current.facilities,
                builder: (BuildContext context, state) {
                  if (state.getFacilitiesStatus.isInProgress) {
                    return const Padding(
                      padding: EdgeInsets.all(16),
                      child: CircularProgressIndicator.adaptive(),
                    );
                  }
                  final facilities = state.facilities;
                  return Flexible(
                    child: SingleChildScrollView(
                      child: Column(
                        children: List.generate(
                          facilities.length,
                          (index) {
                            final facility = facilities[index];
                            final isSelected =
                                selectedFacilityTypes.contains(facility.id);
                            return WSwitchTile(
                              title: facility.title,
                              isSelectedDefault: isSelected,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 12),
                              includeIcon: true,
                              hasDivider: index != facilities.length - 1,
                              icon: AnimatedContainer(
                                duration: AppConstants.animationDuration,
                                padding: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  color: isSelected
                                      ? AppColors.aliceBlue1
                                      : AppColors.solitude,
                                ),
                                child: WImage(
                                  imageUrl: facility.icon,
                                  color:
                                      isSelected ? AppColors.dodgerBlue : null,
                                  borderRadius: BorderRadius.circular(6),
                                  width: 24,
                                  height: 24,
                                  errorWidget: AnimatedCrossFade(
                                    duration: AppConstants.animationDuration,
                                    firstChild: SvgPicture.asset(
                                      AppIcons.iconPlaceHolder,
                                      color: AppColors.dodgerBlue,
                                    ),
                                    secondChild: SvgPicture.asset(
                                      AppIcons.iconPlaceHolder,
                                    ),
                                    crossFadeState: isSelected
                                        ? CrossFadeState.showFirst
                                        : CrossFadeState.showSecond,
                                  ),
                                ),
                              ),
                              onSwitch: (val) {
                                if (val) {
                                  selectedFacilityTypes = [
                                    ...selectedFacilityTypes,
                                    facility.id
                                  ];
                                } else {
                                  selectedFacilityTypes.remove(facility.id);
                                  selectedFacilityTypes = [
                                    ...selectedFacilityTypes
                                  ];
                                }
                                setState(() {});
                              },
                            );
                          },
                        ),
                      ),
                    ),
                  );
                },
              ),
              WButton(
                onTap: () {
                  widget.onFacilityTypesChanged(selectedFacilityTypes);
                  Navigator.pop(context);
                },
                text: LocaleKeys.confirm.tr(),
                margin:
                    EdgeInsets.fromLTRB(16, 16, 16, context.padding.bottom + 4),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
