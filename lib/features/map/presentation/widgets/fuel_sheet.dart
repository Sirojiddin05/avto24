import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';
import 'package:i_watt_app/features/common/presentation/blocs/fuel_types_bloc/fuel_types_bloc.dart';
import 'package:i_watt_app/features/common/presentation/widgets/paginator.dart';
import 'package:i_watt_app/features/common/presentation/widgets/sheet_header_widget.dart';
import 'package:i_watt_app/features/common/presentation/widgets/sheet_wrapper.dart';
import 'package:i_watt_app/features/common/presentation/widgets/w_switch_tile.dart';
import 'package:i_watt_app/generated/locale_keys.g.dart';

class FuelSheet extends StatefulWidget {
  final List<int> defaultSelectedFuels;
  const FuelSheet({super.key, required this.defaultSelectedFuels});

  @override
  State<FuelSheet> createState() => _FuelSheetState();
}

class _FuelSheetState extends State<FuelSheet> {
  late final List<int> selectedFuels;

  @override
  void initState() {
    super.initState();
    selectedFuels = [...widget.defaultSelectedFuels];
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
                title: LocaleKeys.working_mode.tr(),
              ),
              BlocBuilder<FuelTypesBloc, FuelTypesState>(
                builder: (context, state) {
                  final fuelTypes = state.fuelTypes;
                  return Flexible(
                    child: Paginator(
                      shrinkWrap: true,
                      padding: EdgeInsets.only(bottom: context.padding.bottom + 12),
                      paginatorStatus: state.getFuelTypesStatus,
                      physics: const BouncingScrollPhysics(),
                      itemCount: fuelTypes.length,
                      itemBuilder: (context, index) {
                        final fuel = fuelTypes[index];
                        return WSwitchTile(
                          title: fuel.name,
                          isSelectedDefault: selectedFuels.contains(fuel.id),
                          icon: SvgPicture.network(fuel.icon, width: 40, height: 40),
                          onSwitch: (val) {
                            if (val) {
                              selectedFuels = [...selectedFuels, fuel.id];
                            } else {
                              selectedFuels.remove(fuel.id);
                              selectedFuels = [...selectedFuels];
                            }
                          },
                        );
                      },
                      separatorBuilder: (context, index) {
                        if (index == fuelTypes.length - 1) return const SizedBox();
                        return Divider(
                          indent: 52,
                          color: context.theme.dividerColor,
                          height: 1,
                          thickness: 1,
                        );
                      },
                      fetchMoreFunction: () {
                        context.read<FuelTypesBloc>().add(const GetMoreFuelTypesEvent());
                      },
                      hasMoreToFetch: state.hasMoreToFetch,
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
