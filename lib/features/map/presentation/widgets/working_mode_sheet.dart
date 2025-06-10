import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/enums/working_mode_enum.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/sheet_header_widget.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/sheet_wrapper.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_button.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_switch_tile.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

class WorkingModeSheet extends StatefulWidget {
  final List<String> selectedWorkingModes;
  final ValueChanged<List<String>> onWorkingModeChanged;

  const WorkingModeSheet({super.key, required this.selectedWorkingModes, required this.onWorkingModeChanged});

  @override
  State<WorkingModeSheet> createState() => _WorkingModeSheetState();
}

class _WorkingModeSheetState extends State<WorkingModeSheet> {
  late List<String> selectedWorkingModes;

  @override
  void initState() {
    super.initState();
    selectedWorkingModes = [...widget.selectedWorkingModes];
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
              SheetHeaderWidget(title: context.localize(NavigatorLocaleKeys.working_mode)),
              const SizedBox(height: 4),
              Column(
                children: List.generate(
                  WorkingModeEnum.values.length,
                  (index) {
                    final mode = WorkingModeEnum.values[index];
                    final isSelected = selectedWorkingModes.contains(mode.key);
                    return WSwitchTile(
                      title: mode.title.tr(),
                      isSelectedDefault: isSelected,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      includeIcon: true,
                      hasDivider: index != WorkingModeEnum.values.length - 1,
                      icon: AnimatedCrossFade(
                        crossFadeState: isSelected ? CrossFadeState.showFirst : CrossFadeState.showSecond,
                        firstChild: SvgPicture.asset(
                          mode.selectedIcon(),
                          width: 40,
                          height: 40,
                          package: AppConstants.packageImage,
                        ),
                        secondChild: SvgPicture.asset(
                          mode.unSelectedIcon(),
                          width: 40,
                          height: 40,
                          package: AppConstants.packageImage,
                        ),
                        duration: const Duration(milliseconds: 300),
                      ),
                      onSwitch: (val) {
                        if (index == 0) {
                          if (selectedWorkingModes.contains(WorkingModeEnum.all.key)) {
                            selectedWorkingModes = [];
                          } else {
                            selectedWorkingModes =
                                List.generate(WorkingModeEnum.values.length, (i) => WorkingModeEnum.values[i].key);
                          }
                        } else {
                          if (val) {
                            selectedWorkingModes = [...selectedWorkingModes, mode.key];
                            if (selectedWorkingModes.length == WorkingModeEnum.values.length - 1) {
                              selectedWorkingModes = [...selectedWorkingModes, WorkingModeEnum.all.key];
                            }
                          } else {
                            selectedWorkingModes.remove(mode.key);
                            if (selectedWorkingModes.contains(WorkingModeEnum.all.key)) {
                              selectedWorkingModes.remove(WorkingModeEnum.all.key);
                            }
                            selectedWorkingModes = [...selectedWorkingModes];
                          }
                        }
                        setState(() {});
                      },
                    );
                  },
                ),
              ),
              WButton(
                onTap: () {
                  widget.onWorkingModeChanged(selectedWorkingModes);
                  Navigator.pop(context);
                },
                text: context.localize(NavigatorLocaleKeys.confirm),
                margin: EdgeInsets.fromLTRB(16, 16, 16, context.padding.bottom + 4),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
